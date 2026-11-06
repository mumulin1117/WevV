#!/usr/bin/env python3
"""Exercise the bundled Settings render/actions and SDK close flow offline."""
import json
import subprocess

import wevv_room_bundle as bundle
from wevv_swift_source import SUPPORT_SOURCES


def main():
    files, metadata = bundle.verify(SUPPORT_SOURCES / "vanillaBeanIcingDonut.data",
                                    SUPPORT_SOURCES / "vanillaBeanIcingDonut.manifest.data", bundle.host_version())
    sdk = files["index.html"].decode()
    start = sdk.index("SettingsMenu_vue_vue_type_script_setup_true_lang_default=")
    menu = sdk[start:sdk.index(",SettingsMenu_default=", start)]
    start = sdk.index("async function ee(_){if(!W||U.value||!k.authenticated)")
    confirmation = sdk[start:sdk.index("function Z(){J+=1", start)]
    start = sdk.index("function Q(_=`session-invalid`)")
    close = sdk[start:sdk.index("O.onUnmount(installSdkClose", start)]
    start = sdk.index("O.onUnmount(installSdkClose(async _=>", start) + len("O.onUnmount(installSdkClose(")
    release = sdk[start:sdk.index(")),O.onUnmount(installApplicationRuntime", start)]
    source = r'''
const assert=require('node:assert/strict'),vm=require('node:vm');
const input=JSON.parse(require('node:fs').readFileSync(0,'utf8'));
let checks=0;
const check=(name,body)=>{try{body();checks++}catch{throw Error('Settings check failed: '+name)}};
const node=(tag,props,children)=>({tag,props:props||{},children});
const context={
 defineComponent:x=>x,computed:fn=>({get value(){return fn()}}),useI18n:()=>({t:x=>x}),
 openBlock:()=>{},createElementBlock:node,createBaseVNode:node,createBlock:node,
 createCommentVNode:()=>null,renderList:(items,render)=>items.map(render),
 toDisplayString$1:x=>String(x),unref:x=>x,publicAsset:x=>x,Icon:'Icon',Fragment:'Fragment'
};
for(const name of input.menu.match(/\b_hoisted_[A-Za-z0-9_$]+/g)||[])context[name]={};
vm.createContext(context);vm.runInContext(input.menu,context);
function buttons(value,result=[]){
 if(Array.isArray(value))value.forEach(x=>buttons(x,result));
 else if(value&&typeof value==='object'){
  if(value.tag==='button')result.push(value);
  buttons(value.children,result);
 }
 return result;
}
for(const cp of [false,true]){
 const events=[],props={disabled:false,showCpSettings:cp,balance:123,backpackUnread:false};
 const render=context.SettingsMenu_vue_vue_type_script_setup_true_lang_default.setup(props,{emit:(...args)=>events.push(args)});
 const items=buttons(render(props,[]));
 items.forEach(item=>item.props.onClick());
 const targets=events.filter(x=>x[0]==='select').map(x=>x[1]);
 check('visible Settings actions cp='+cp,()=>assert.deepEqual(targets,[
  '/profile/diamonds','/profile/store','/profile/backpack','/profile/level','check-in',
  ...(cp?['/profile/cp-settings']:[]),'/profile/feedback','/profile/blocklist','sign-out','delete-account']));
 props.disabled=true;
 check('disable actions while busy cp='+cp,()=>assert.ok(buttons(render(props,[])).every(x=>x.props.disabled)));
}
let W=true,J=0,q=false,R={value:false},z={value:false},events=[],confirmValue=true;
let failRelease=false,afterConfirm=()=>{},j={sessionEpoch:{value:1}},k={authenticated:true,user:{id:'fixture'}};
const U={get value(){return R.value||z.value}},sdkHostState={closing:false,closed:false};
const S=x=>x,D={error:()=>events.push('error')};
const M={confirm:async options=>{events.push(['confirm',options]);afterConfirm();return confirmValue},
 invoke:async(method,params)=>{events.push([method,params]);return null}};
const beginAppStartup=()=>events.push('startup');
const Z=async()=>{events.push('release');if(failRelease)throw Error('release failed')};
const failAppStartup=()=>events.push('failed');
''' + close + r'''
const release=''' + release + r''';
const requestSdkClose=reason=>release(reason),N={signOut:()=>Q('sign-out')};
''' + confirmation + r'''
function reset(){W=true;J=0;q=false;R.value=false;z.value=false;events=[];confirmValue=true;
 failRelease=false;afterConfirm=()=>{};j.sessionEpoch.value=1;k.authenticated=true;k.user.id='fixture';sdkHostState.closing=false;sdkHostState.closed=false}
(async()=>{
 for(const action of ['sign-out','delete-account']){
  reset();await ee(action);
  check('confirm '+action,()=>assert.equal(events[0][1].title,action==='sign-out'?'profile.signOut':'profile.deleteAccountTitle'));
  check('release then close to native login '+action,()=>{
   assert.equal(events.at(-1)[0],'host.close');assert.equal(events.at(-1)[1].target,1);
   assert.ok(events.indexOf('release')<events.length-1);assert.equal(R.value,false);assert.equal(z.value,false);
  });
 }
 reset();confirmValue=false;await ee('sign-out');
 check('cancel retains session',()=>assert.equal(events.length,1));
 reset();afterConfirm=()=>j.sessionEpoch.value++;await ee('sign-out');
 check('stale session cannot sign out new account',()=>assert.equal(events.length,1));
 reset();afterConfirm=()=>k.user.id='other';await ee('sign-out');
 check('stale user cannot sign out new account',()=>assert.equal(events.length,1));
 reset();R.value=true;await ee('sign-out');
 check('busy rejects duplicate action',()=>assert.equal(events.length,0));
 reset();k.authenticated=false;await ee('sign-out');
 check('guest rejects action',()=>assert.equal(events.length,0));
 reset();failRelease=true;await ee('sign-out');
 check('failed release never reports closed',()=>assert.ok(!events.some(x=>Array.isArray(x)&&x[0]==='host.close')));
 check('failed release restores failure state',()=>assert.ok(events.includes('failed')&&events.includes('error')));
 reset();await requestSdkClose('back');
 check('ordinary back keeps native login',()=>assert.equal(events.at(-1)[1].target,0));
 reset();await requestSdkClose('host');
 check('native close does not echo host.close',()=>assert.ok(!events.some(x=>Array.isArray(x)&&x[0]==='host.close')));
 console.log('PASS: '+checks+' actual bundled Settings menu, confirmation and release/close checks; offline only');
})().catch(error=>{console.error(error.message);process.exitCode=1});
'''
    payload = {"menu": menu}
    subprocess.run(["node", "-e", source], input=json.dumps(payload), text=True, check=True)
    routes = bundle.config_json(files["config/page-routes.js"], "PAGE_ROUTES")[0]
    assert routes["routes"]["/profile/settings"] == "/profile/settings"
    assert metadata["environment"] == "production"
    for record in json.loads(files["webapp-manifest.json"])["managedFiles"]:
        content = files[record["file"]]
        assert len(content) == record["bytes"] and bundle.sha256(content) == record["sha256"]
    print("PASS: complete encrypted archive, thin configuration, final managed hashes and Settings route")


if __name__ == "__main__":
    main()
