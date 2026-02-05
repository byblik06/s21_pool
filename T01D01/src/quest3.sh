#!/bin/bash

mv door_management_fi door_management_files
cd door_management_files
mkdir door_configuration
mkdir door_logs
mkdir door_map

for file in *.log;
do
mv $file door_logs/$file
done

for file in *.conf;     
do
mv $file door_configuration/$file
done

mv door_map_1.1 door_map/door_map_1.1

