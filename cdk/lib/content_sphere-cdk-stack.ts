
import * as cdk from 'aws-cdk-lib';
import { Construct } from 'constructs';
import * as ec2 from 'aws-cdk-lib/aws-ec2';
import * as s3 from 'aws-cdk-lib/aws-s3';

export class ContentSphereCdkStack extends cdk.Stack {
  constructor(scope: Construct, id: string, props?: cdk.StackProps) {
    super(scope, id, props);

    // 1. Create VPC with a public subnet
    const vpc = new ec2.Vpc(this, 'ContentSphereVPC', {
      maxAzs: 1,
      natGateways: 0,
      subnetConfiguration: [
        {
          name: 'PublicSubnet',
          subnetType: ec2.SubnetType.PUBLIC,
          cidrMask: 24,
        },
      ],
    });

    // 2. Create security group
    const securityGroup = new ec2.SecurityGroup(
      this,
      'ContentSphereSecurityGroup',
      {
        vpc,
        description: 'Allow HTTP traffic',
        allowAllOutbound: true,
      }
    );

    securityGroup.addIngressRule(
      ec2.Peer.anyIpv4(),
      ec2.Port.tcp(80),
      'Allow HTTP traffic'
    );

    // 3. Create EC2 instance
    const instance = new ec2.Instance(this, 'ContentSphereEC2', {
      vpc,
      vpcSubnets: {
        subnetType: ec2.SubnetType.PUBLIC,
      },
      instanceType: new ec2.InstanceType('t3.micro'),
      machineImage: ec2.MachineImage.latestAmazonLinux2023(),
      securityGroup,
    });

    // Install Nginx and create a simple website
    instance.addUserData(
     'dnf install -y nginx',
     'systemctl enable nginx',
     'systemctl start nginx',
     'echo "<h1>ContentSphere</h1><p>Infrastructure Provisioned using AWS CDK</p>" > /usr/share/nginx/html/index.html'
     );

    // 4. Allocate Elastic IP
    const elasticIP = new ec2.CfnEIP(this, 'ContentSphereElasticIP', {
      domain: 'vpc',
    });

    // Associate Elastic IP with EC2
    new ec2.CfnEIPAssociation(this, 'ContentSphereEIPAssociation', {
      allocationId: elasticIP.attrAllocationId,
      instanceId: instance.instanceId,
    });

    // 5. Create secure S3 bucket
    const bucket = new s3.Bucket(this, 'ContentSphereBucket', {
      versioned: true,
      encryption: s3.BucketEncryption.S3_MANAGED,
      blockPublicAccess: s3.BlockPublicAccess.BLOCK_ALL,
      removalPolicy: cdk.RemovalPolicy.DESTROY,
      autoDeleteObjects: true,
    });

    // 6. Display deployment outputs
    new cdk.CfnOutput(this, 'EC2InstanceId', {
      value: instance.instanceId,
    });

    new cdk.CfnOutput(this, 'WebsitePublicIP', {
      value: elasticIP.ref,
    });

    new cdk.CfnOutput(this, 'S3BucketName', {
      value: bucket.bucketName,
    });

    new cdk.CfnOutput(this, 'VPCId', {
      value: vpc.vpcId,
    });
  }
}

