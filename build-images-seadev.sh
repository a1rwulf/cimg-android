#!/usr/bin/env bash
set -eo pipefail

docker build --file 2025.08/Dockerfile -t cimg/android:2025.08.1 -t cimg/android:2025.08 --platform linux/amd64 .
docker build --file 2025.08/ndk/Dockerfile -t cimg/android:2025.08.1-ndk -t cimg/android:2025.08-ndk --platform linux/amd64 .
docker build --file 2025.08/flutter/Dockerfile -t ci/android:2025.08.1-flutter-3.32.8 --platform linux/amd64 --build-arg flutter_version=3.32.8 .
docker build --file 2025.08/flutter/Dockerfile -t ci/android:2025.08.1-flutter-3.35.1 --platform linux/amd64 --build-arg flutter_version=3.35.1 .
docker build --file 2025.08/flutter/Dockerfile -t ci/android:2025.08.1-flutter-3.35.5 --platform linux/amd64 --build-arg flutter_version=3.35.5 .

docker image tag ci/android:2025.08.1-flutter-3.32.8 registry.seadev-studios.com/ci/android:2025.08.1-flutter-3.32.8
docker image tag ci/android:2025.08.1-flutter-3.35.1 registry.seadev-studios.com/ci/android:2025.08.1-flutter-3.35.1
docker image tag ci/android:2025.08.1-flutter-3.35.5 registry.seadev-studios.com/ci/android:2025.08.1-flutter-3.35.5

docker push registry.seadev-studios.com/ci/android:2025.08.1-flutter-3.32.8
docker push registry.seadev-studios.com/ci/android:2025.08.1-flutter-3.35.1
docker push registry.seadev-studios.com/ci/android:2025.08.1-flutter-3.35.5