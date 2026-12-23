local ok,s=pcall(function() return game:HttpGet("https://raw.githubusercontent.com/lewnemosh/cosmo-client/main/cosmo_client.lua") end)
if not ok or not s or s=="" then s=game:HttpGet("https://cdn.jsdelivr.net/gh/lewnemosh/cosmo-client@main/cosmo_client.lua") end
loadstring(s)()
