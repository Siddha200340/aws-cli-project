#!/bin/bash

#################
# Author: Siddhartha
# Date: 28th-Oct
#
# Version: v1
# This script will report th aws resource usage
##################

set -x

# AWS S3
# AWS EC2
# AWS Lambda
# AWS IAM Users

# list s3 buckets
echo "Print list of s3 buckets"
aws s3 ls > resourceTracker

# list ec2 instances
echo "Print list of ec2"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId' > resourceTracker

# list lambda 
echo "Print list of lambda"
aws lambda list-functions > resourceTracker

#llist IAM Users
echo "Print list of IAM Users"
aws iam list-users > resourceTracker
