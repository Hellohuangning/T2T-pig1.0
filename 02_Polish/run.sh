#!/bin/bash
set -ex

# Print the start time.
date

# Print the hostname where the job is running.
hostname

# Run the Cromwell workflow manager to execute the WDL script.
/opt/jdk-11.0.6/bin/java -Xmx20g -Dsystem.job-shell=/bin/bash -jar /export/pipeline/RNASeq/Software/Cromwell/cromwell-80.jar run main.wdl -i run.json

# Print the end time.
date

# Create a flag file to indicate successful completion.
touch done