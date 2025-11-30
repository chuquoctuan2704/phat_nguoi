#!/bin/bash

echo run setup ...

flutter clean

flutter pub get

cd ios && pod install && cd ..

flutter pub run build_runner watch --delete-conflicting-outputs