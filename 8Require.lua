--******************多脚本执行*******************************
--全局变量与本地变量***                                                 ****************************
--lua中声明变量默认全局变量
--使用local 关键字声明局部变量
 local num=132

--多脚本执行*******************************
--关键字 require 使用方法 request("脚本名")
require('-test')
--只要require执行过的脚本，其脚本中任何类型的全局变量都可以被调用  
--require加载执行过的脚本，再次require该脚本不会执行
print("调用test中的全局变量"..globle)
--会报错
--print("调用test中的局部变量"..loacly)
--但是如果有返回局部就不报错
--require执行一个脚本时，可以在被被调用脚本中返一个期望使用的值
package.loaded["-test"]=nil
local Relocaly=require("-test")
print("调用test中的局部变量?????"..Relocaly)

--脚本卸载*******************************
--package.loaded["脚本名"]查看脚本是否require过
bool= package.loaded["-test"]
print(bool)
--将loaded的值置空，视为卸载
package.loaded["-test"]=nil
print("置空卸载")
require("-test")
--大G表*******************************  
--此表是一个总表，声明过的全局变量都存在表里,不会存入局部变量
for i,j in pairs(_G) do
	--print(i,j)
end