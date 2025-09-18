--面向对象实现 
--万物之父 所有对象的基类 Object
--封装
Object={}
--实例化方法
function Object:new()
    local obj={}
    self.__index = self
    --给空对象设置元表 以及 __index
    setmetatable(obj,self)
   return obj
end
--继承
function Object:subClass(className)
    --根据名字生成一张表 就是一个类
    _G[className]={}
    local obj=_G[className]
    --设置自己的“父类”
    obj.base=self
    --设置__index,以及 元表
    self.__index = self
    setmetatable(obj,self)
end

--申明一个新的类
Object:subClass("GameObject")
--成员变量
GameObject.id=0
GameObject.PosX=0;
GameObject.PosY=0;
GameObject.PosZ=0;
--成员方法
function GameObject:Move()
    --self.base.Move(self)
    self.PosX=self.PosX+1
    self.PosY=self.PosY+1
    print("移动了")
end
--实例化对象使用
local g1=GameObject:new()
g1:Move()
print(g1.PosX..","..g1.PosY)


--申明一个新的类 Player 继承 GameObject
GameObject:subClass("Player")
--多态 重写了 GameObject的Move方法
function Player:Move()
    --base调用父类方法 用.自己传第一个参数
   self.base.Move(self)
end
print("****")
--实例化Player对象
local p1=Player:new()
p1:Move()
print(p1.PosX..","..p1.PosY)