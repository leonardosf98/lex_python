import {
  LexRuntimeV2Client,
} from "@aws-sdk/client-lex-runtime-v2";
import { fromCognitoIdentityPool } from "@aws-sdk/credential-providers";

const region = process.env.VUE_APP_AWS_REGION;
const identityPoolId = process.env.VUE_APP_IDENTITY_POOL_ID;

const lexClient = new LexRuntimeV2Client({
  region,
  credentials: fromCognitoIdentityPool({
    clientConfig: { region },
    identityPoolId,
  }),
});

export { lexClient };