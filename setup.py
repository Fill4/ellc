import subprocess
from setuptools import setup
from setuptools.command.build_py import build_py

class BuildPyWithMake(build_py):
    def run(self):
        subprocess.check_call(['make'])
        subprocess.check_call(['make', 'install'])
        super().run()

setup(cmdclass={'build_py': BuildPyWithMake})
