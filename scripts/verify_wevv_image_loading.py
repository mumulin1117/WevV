"""Compile and execute the shipping UIKit image pipeline on an iOS simulator."""
import argparse
from pathlib import Path
import subprocess
import tempfile

from wevv_swift_source import APP_SOURCES, STRING_HELPER

parser = argparse.ArgumentParser()
parser.add_argument('--device', required=True, help='Booted iOS simulator UUID')
args = parser.parse_args()
sdk = subprocess.check_output(['xcrun', '--sdk', 'iphonesimulator', '--show-sdk-path'], text=True).strip()
with tempfile.TemporaryDirectory(prefix='wevv-image-checks-') as folder:
    executable = Path(folder) / 'ImageChecks'
    subprocess.run([
        'xcrun', 'swiftc', '-swift-version', '5', '-parse-as-library', '-sdk', sdk,
        '-target', 'arm64-apple-ios26.2-simulator', str(STRING_HELPER),
        str(APP_SOURCES / 'WevEnd/crustCaramelizationStudy.swift'),
        str(Path(__file__).with_name('WevVImageLoadingVerification.swift')),
        '-o', str(executable)
    ], check=True)
    subprocess.run(['xcrun', 'simctl', 'spawn', args.device, str(executable)], check=True, timeout=45)
