--条件分支，switch在lua中不支持
--[[if 条件 then 执行 else 执行 end单分支
if 条件 then 执行 elseif 条件 then 执行 else 执行 end 
]]
a=9
if a>5 then
	print(a+1)
else
	print("不够大")
end

if a>9 then 
	print("够大")
elseif a==9 then
	print("9+1".."够大，加点")
else 
	print("太小咯")
	end
