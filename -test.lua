globle= "some value"
local loacly = "123"
print("开始测试")
print("测试全局变量"..globle)
print("测试局部变量"..loacly)
--返回局部变量，使得外部也能用
return loacly,globle