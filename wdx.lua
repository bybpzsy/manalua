require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
Http.download("https://gh-proxy.com/https://codeload.github.com/bybpzsy/manalua/zip/refs/tags/game.tsdb","/storage/emulated/0/a.zip",cookie,header,function(a,b)
print(a)
ZipUtil.unzip("/storage/emulated/0/a.zip","/data/user/0/com.gamelua.manalua/files/script/manual/")
function exec(cmd)
  local p=io.popen(string.format('%s',cmd))
  local s=p:read("*a")
  p:close()
  return s
end
print(exec("cp -r /data/user/0/com.gamelua.manalua/files/script/manual/manalua-game.tsdb/game.tsdb /data/user/0/com.gamelua.manalua/files/script/manual/game.tsdb"))
print(exec("rm -r /data/user/0/com.gamelua.manalua/files/script/manual/manalua-game.tsdb/"))
Toast.makeText(activity, "已完成",Toast.LENGTH_SHORT).show()
end)
