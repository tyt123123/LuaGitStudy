----------无参数,无返回值函数------------
local function npnrf1()
    print("无参数,无返回值函数1")
end
 local npnrf2=function ()
    print("无参数,无返回值函数2")
 end
 npnrf1() npnrf2()
-------------无参数,无返回值函数------------
---
---
-------------有参数,无返回值函数------------
local function hpnrf1(a)
    print("有参数,无返回值函数1"..a)
end
 local hpnrf2=function (a)
    print("有参数,无返回值函数2"..a)
 end
 --不传参数,默认参数是nil,参数个数不匹配则丢弃多余参数
----------------有参数,无返回值函数------------
---
---
-----------------无参数,有返回值--------------
local function nphr1 ()
    return "无参数,有返回值函数1",1,true
end
local temp=nphr1()
local temp1,temp2,temp3=nphr1()
print(type(temp))
print(type(temp1)..type(temp2)..type(temp3))
--承接参数不匹配,多余返回值丢弃.用多个承接值匹配返回个数
--------------------无参数,有返回值--------------


--------------------函数的类型----------------------
TypeF5=function (a,b)
    return a+b
end
print(type(TypeF5))
-----------------------函数的类型----------------------



--------------------函数的重载----------------------
--不支持重载,默认调用最后个定义的函数
--------------------函数的重载----------------------



--------------------函数的变长参数----------------------
local function varg(...)
    local arg={...}
    for i=1,#arg do
        print(arg[i])
    end
end
-----------------------函数的变长参数----------------------


--------------------函数的嵌套----------------------
local function InnerF1_Out()
    InnerF_In=function ()
        print("InnerF1_In")
    end
    return InnerF_In
end
local temp=InnerF1_Out()
temp()

local function OuterF2_Out()
    return function ()
        print("InnerF2_In")
    end
end
local temp=OuterF2_Out()
temp()
-----------------------函数的嵌套----------------------



--------------------函数的闭包----------------------
local function closure(a)
    return function (b)
       return a+b
    end
end
local temp=closure(1)
print(temp(2))
-----------------------函数的闭包----------------------



