print("**********元表************")
print("**********元表概念************")
--任何表变量都可以作为另一个表变量的元表
--任何表变量都可以有自己的元表（爸爸）
--当我们子表中进行一些特定操作时
--会执行元表中的内容
print("**********设置元表************")
meta={}
myTable={}
--设置元表函数
--第一个参数 子表
--第二个参数 元表（爸爸）
setmetatable(myTable, meta)--设置元表函数
print("**********特定操作************")
print("**********特定操作-__tostring************")
meta2={
	--__tostring = function()
	--	return "Tang"
	__tostring = function(t)
        return t.name
	end,
	__call = function(table)--当子表被当做一个函数来使用时 会默认调用这个__call方法
		print(table.name)
		print(table.a)
		print(table.b)
	end
}
myTable2={name = "TYT"}
setmetatable(myTable2, meta2)
print(myTable2)
print("**********特定操作-__call************")
myTable3={name = "ttt",a=1,b=2}
setmetatable(myTable3, meta2)
myTable3()--调用元表的 __call方法,只有实现了__call方法时，才会调用__call方法，将子表当做函数使用
--设置元表函数
--第一个参数 子表
--第二个参数 元表（爸爸）

print("**********特定操作-运算符重载************")

meta4 = {
	--相当于运算符重载 当子表使用+运算符时 会调用该方法
	--运算符+
	__add = function(t1, t2)
		return t1.age + t2.age
	end,
	--运算符-
	__sub = function(t1, t2)
		return t1.age - t2.age
	end,
	--运算符*
	__mul = function(t1, t2)
		return 1
	end,
	--运算符/
	__div = function(t1, t2)
		return 2
	end,
	--运算符%
	__mod = function(t1, t2)
		return 3
	end,
	--运算符^
	__pow = function(t1, t2)
		return 4
	end,
	--运算符==
	__eq = function(t1, t2)
		return true
	end,
	--运算符<
	__lt = function(t1, t2)
		return true
	end,
	--运算符<=
	__le = function(t1, t2)
		return false
	end,
	--运算符..
	__concat = function(t1, t2)
		return "567"
	end

}
myTable4 = {age = 1}
setmetatable(myTable4, meta4)
myTable5 = {age = 2}
setmetatable(myTable5, meta4)

print(myTable4 + myTable5)
print(myTable4 - myTable5)
print(myTable4 * myTable5)
print(myTable4 / myTable5)
print(myTable4 % myTable5)
print(myTable4 ^ myTable5)

--如果要用条件运算符 来比较两个对象
--这两个对象的元表一定要一致 才能准确调用方法
print(myTable4 == myTable5)
print(myTable4 > myTable5)
print(myTable4 <= myTable5)

print(myTable4 .. myTable5)

print("**********特定操作-__index和__newIndex************")
meta6Father={
	name = "ttt"
}
meta6Father.__index = meta6Father
meta6={
	age = 2
}
--__index的赋值 写在表外面来初始化
meta6.__index = meta6
myTable6={}
setmetatable(myTable6,meta6)
setmetatable(meta6,meta6Father)
--得到元表的方法
getmetatable(myTable6)

--__index 当子表中 找不到某一个属性时,会到元表中 __index指定的表去找属性
print(myTable6.age)
print(myTable6.name)
--rawget 当我们使用它是 会去找自己身上有没有这个变量
--myTable6.age = 1
rawget(myTable6,"age")--只在自己身上找，不会去元表中找，即使设置了元表


--newIndex 当赋值时，如果赋值一个不存在的索引
--那么会把这个值赋值到newindex所指的表中 不会修改自己
meta7={}
meta7_1={}
meta7.__newindex = meta7_1
myTable7={}
setmetatable(myTable7,meta7)
myTable7.age = 1
print(myTable7.age)
print(meta7_1.age)
--rawset 该方法 会忽略newindex的设置 只会改自己的变量
rawset(myTable7,"age",2)

