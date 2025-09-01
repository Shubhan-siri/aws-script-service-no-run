#!/bin/bash

# sabhi available regions nikal lo
regions=$(aws ec2 describe-regions --query "Regions[].RegionName" --output text)

for region in $regions; do
  echo "=============================="
  echo "Checking region: $region"
  echo "=============================="

  # --- EC2 Instances ---
  instances=$(aws ec2 describe-instances --region $region \
              --query "Reservations[].Instances[].InstanceId" --output text 2>/dev/null)
  if [ -z "$instances" ]; then
    echo "  No EC2 instances running"
  else
    echo "  Running EC2 instances: $instances"
  fi

  # --- EBS Volumes (unattached bhi paisa khate hain) ---
  volumes=$(aws ec2 describe-volumes --region $region \
            --query "Volumes[].VolumeId" --output text 2>/dev/null)
  if [ -z "$volumes" ]; then
    echo "  No EBS volumes found"
  else
    echo "  EBS Volumes: $volumes"
  fi

  # --- Elastic IPs ---
  eips=$(aws ec2 describe-addresses --region $region \
         --query "Addresses[].PublicIp" --output text 2>/dev/null)
  if [ -z "$eips" ]; then
    echo "  No Elastic IPs allocated"
  else
    echo "  Elastic IPs: $eips"
  fi

  # --- RDS Databases ---
  rds=$(aws rds describe-db-instances --region $region \
        --query "DBInstances[].DBInstanceIdentifier" --output text 2>/dev/null)
  if [ -z "$rds" ]; then
    echo "  No RDS instances running"
  else
    echo "  Running RDS instances: $rds"
  fi

  # --- Lambda Functions ---
  lambda=$(aws lambda list-functions --region $region \
           --query "Functions[].FunctionName" --output text 2>/dev/null)
  if [ -z "$lambda" ]; then
    echo "  No Lambda functions found"
  else
    echo "  Lambda functions: $lambda"
  fi

  # --- EKS Clusters ---
  eks=$(aws eks list-clusters --region $region \
        --query "clusters[]" --output text 2>/dev/null)
  if [ -z "$eks" ]; then
    echo "  No EKS clusters found"
  else
    echo "  EKS clusters: $eks"
  fi

  # --- DynamoDB Tables ---
  dynamo=$(aws dynamodb list-tables --region $region \
           --query "TableNames[]" --output text 2>/dev/null)
  if [ -z "$dynamo" ]; then
    echo "  No DynamoDB tables"
  else
    echo "  DynamoDB tables: $dynamo"
  fi

  # --- Elasticache Clusters ---
  elasticache=$(aws elasticache describe-cache-clusters --region $region \
                --query "CacheClusters[].CacheClusterId" --output text 2>/dev/null)
  if [ -z "$elasticache" ]; then
    echo "  No Elasticache clusters"
  else
    echo "  Elasticache clusters: $elasticache"
  fi

  # --- Redshift Clusters ---
  redshift=$(aws redshift describe-clusters --region $region \
             --query "Clusters[].ClusterIdentifier" --output text 2>/dev/null)
  if [ -z "$redshift" ]; then
    echo "  No Redshift clusters"
  else
    echo "  Redshift clusters: $redshift"
  fi

  echo ""
done

# --- Global Service: S3 Buckets ---
echo "=============================="
echo "Checking Global: S3"
echo "=============================="
s3=$(aws s3api list-buckets --query "Buckets[].Name" --output text 2>/dev/null)
if [ -z "$s3" ]; then
  echo "  No S3 buckets found"
else
  echo "  S3 Buckets: $s3"
fi

# --- Global Service: CloudFront ---
echo "=============================="
echo "Checking Global: CloudFront"
echo "=============================="
cf=$(aws cloudfront list-distributions --query "DistributionList.Items[].Id" --output text 2>/dev/null)
if [ -z "$cf" ]; then
  echo "  No CloudFront distributions found"
else
  echo "  CloudFront Distributions: $cf"
fi

