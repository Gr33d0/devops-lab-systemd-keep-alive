#!/usr/bin/env bash
rc=0
if [ -f clippy.service ] && grep -q '^ExecStart=' clippy.service && grep -qE '^Restart=(on-failure|always)' clippy.service; then echo "- ✅ clippy.service has ExecStart and a Restart policy"
else echo "- ❌ clippy.service is missing, or lacks ExecStart / Restart=on-failure|always"; rc=1; fi
if [ -f clippy.service ] && grep -q '^User=clippy' clippy.service; then echo "- ✅ the service runs as User=clippy"
else echo "- ❌ clippy.service must run as User=clippy"; rc=1; fi
exit $rc
