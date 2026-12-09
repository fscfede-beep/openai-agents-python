<!-- coderabbit-ai-generated:v1 -->

# CodeRabbit Verify setup

In the [CodeRabbit environment settings](https://app.coderabbit.ai/code/environments), select **Custom** setup for this repository and save this command once the script is available on the branch being prepared:

```bash
bash .coderabbit/setup.sh
```

Prepare the environment again, then select the resulting Ready environment in Verify. The file is a script for the saved command to call; adding it to the repository does not update the saved setting. See the [Verify setup guide](https://docs.coderabbit.ai/verify/setup#prepare-an-environment).

<!-- coderabbit-ai-generated:v1 -->

<!-- coderabbit-ai-generated-section:v1:a3e3752b2faf467e5b2ed9ead3022181200f6de7ce60cb779db68e3e0b43e292 -->

Setup needs Bash, a writable checkout and home directory, and access to the dependency index. If `uv` is missing, it also needs `curl` and access to the uv installer and release downloads. Configure Python 3.13 in the environment, or allow uv to download it. Setup creates `.venv` from the existing lockfile and does not require provider credentials. On Linux, a source build of the locked `evdev` dependency also needs a C compiler and Linux input headers.

<!-- /coderabbit-ai-generated:v1 -->

This repository is a Python SDK with no default web app. For browser journeys, configure the startup script and starting URL for the specific app you want Verify to exercise.