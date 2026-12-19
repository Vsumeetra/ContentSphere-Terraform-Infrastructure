#!/usr/bin/env node
import * as cdk from 'aws-cdk-lib/core';
import { ContentSphereCdkStack } from '../lib/content_sphere-cdk-stack';

const app = new cdk.App();
new ContentSphereCdkStack(app, 'ContentSphereCdkStack', {
  env: {
    account: '803714738211',
    region: 'ap-south-1',
  },
});
