#!/bin/zsh

cache="/tmp/ds_balance_cache"
now=$(date +%s)

if [ -f "$cache" ]; then
    mtime=$(stat -f%m "$cache" 2>/dev/null || echo 0)
    if [ $((now - mtime)) -lt 300 ]; then
        cat "$cache"
        exit 0
    fi
fi

if [ -z "$DEEPSEEK_API_KEY" ]; then
    echo "DS🔑?"
    exit 0
fi

balance=$(curl -s -L --max-time 3 \
    -H "Accept: application/json" \
    -H "Authorization: Bearer $DEEPSEEK_API_KEY" \
    'https://api.deepseek.com/user/balance' 2>/dev/null)

total=$(echo "$balance" | jq -r '.balance_infos[0].total_balance // empty' 2>/dev/null)
available=$(echo "$balance" | jq -r '.is_available // false' 2>/dev/null)

if [ -n "$total" ]; then
    if [ "$available" = "true" ]; then
        result="DS ¥$total"
    else
        result="DS⚠ ¥$total"
    fi
else
    result="DS❓"
fi

echo "$result" >"$cache"
echo "$result"
