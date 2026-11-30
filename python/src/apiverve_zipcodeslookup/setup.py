from setuptools import setup, find_packages

import os
lib_folder = os.path.dirname(os.path.realpath(__file__))
requirements_file = os.path.join(lib_folder, 'requirements.txt')
install_requires = ["requests >= 2.25.1", "setuptools >= 56.0.0"]
if os.path.exists(requirements_file):
    with open(requirements_file, 'r') as f:
        install_requires = f.read().splitlines()

setup(
    name='apiverve_zipcodeslookup',
    version='1.2.7',
    packages=find_packages(),
    include_package_data=True,
    install_requires=install_requires,
    description='Zip Codes Lookup finds all postal codes within a city or resolves a code to its city and state, in the US by default and in about 120 more countries with the country parameter. Every US ZIP returns its primary county. Paid plans add the county and state FIPS codes, every county a ZIP crosses, the time zone, coordinates and the distance to a second code.',
    author='APIVerve',
    author_email='hello@apiverve.com',
    url='https://apiverve.com/marketplace/zipcodes?utm_source=pypi&utm_medium=referral&utm_content=homepage',
    classifiers=[
        'Programming Language :: Python :: 3',
        'Operating System :: OS Independent',
    ],
    python_requires='>=3.6',
)