print("**********面向对象************")
print("**********封装************")
--面向对象 类 其实都是基于 table来实现
--元表相关的知识点
Object={}
Object.id=0;
function Object:Test()
    print("测试函数")
    print(self.id+1)
end
--冒号 是会自动将调用这个函数的对象 作为第一个参数传入的写法
function Object:new()
    --self 代表的是 我们默认传入的第一个参数
    --对象就是变量 返回一个新的变量
    --返回出去的内容 本质上就是表对象
    local  obj = {}
    --元表知识 __index 当找自己的变量 找不到时 就会去找元表当中__index指向的内容
    self.__index = self
    setmetatable(obj,self)
    print("*********创建对象*******")
    print("----------------创建的对象-------")
    print(obj)
    print("--------------------------------")
    print("----------------对象的元表-------")
    print(self)
    print("--------------------------------")
    print("****************")
    return obj
end

--**********封装************
--测试继承代码时可以注释这段代码
--local myObj = Object:new()
----print(myObj)
----print(myObj.id)
--myObj:Test()
----对空表中 申明一个新的属性 教做id
--myObj.id = 3
--myObj:Test()
--**********封装************


print("**********继承************")
--C# class 类名 : 继承类
--写一个用于继承的方法
function Object:subClass(className)
    -- _G知识点 是总表 所有声明的全局标量 都以键值对的形式存在其中
    _G[className]={}
    --写相关继承的规则
    --用到元表
    local obj=_G[className]
    self.__index = self
    setmetatable(obj,self)
    print("@"..className.."类设置->元表（基类）是:")
    --子类 定义个base属性 base属性代表父类
    --*************************************************继承中的base部分****************************************************
    obj.base=self
    --*************************************************继承中的base部分****************************************************
    print(getmetatable(obj))
    print("self 调用继承方法者!!!!!!!!!!!!!!!")
    print(self)
    print("obj _G 表!!!!!!!!!!!!!!!!!!!!!")
    print(obj)
end
Object:subClass("Person")
local p1=Person:new()
print(p1.id)
Object:subClass("GameObject")
local g1=GameObject:new()
g1={id=2}
print(g1.id)
--print(getmetatable(g1))
Object:subClass("Test")
local t1=Test:new()
print(t1.id)
--print(_G)
--_G["a"] = 1
--_G.b = "123"
--print(a)
--print(b)


print("**********多态************")
--相同行为 不同表象 就是多态
--相同方法 不同执行逻辑 就是多态
Object:subClass("GameObject1")
GameObject1.PosX = 0
GameObject1.PosY = 0
GameObject1.PosZ=0
function GameObject1:Move()
    self.PosX = self.PosX + 1
    self.PosZ = self.PosZ + 1
    print(self.PosX..self.PosZ)
    print("GameObject移动")
end

GameObject1:subClass("Player")
function Player:Move()
    --base 指的是 GameObject1 表（类）
    --self.base:Move() --这种方式调用 相当于是把基类表 作为第一个参数传入了方法中
    --避免把基类表 传入到方法中 这样相当于就是公用一张表的属性了
    
    --我们如果要执行父类逻辑 我们不要直接使用冒号调用
    --要通过.调用 然后自己传入第一个参数
    self.base.Move(self)
end
local p1=Player:new()
p1:Move()
local p2=Player:new()
p2:Move()
--目前这种写法 有坑 不同对象使用的成员变量 居然是相同的成员变量
--不是自己的


