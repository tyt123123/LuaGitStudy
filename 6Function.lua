--函数*************
--申明前不调用函数，既是先声明再调用

--无参无返回函数*************
f1=function ()
	print("申明方法1")
end
f1()

function f2()
	print("申明方法2")
end
f2()

--有参函数(无类型，任意参数)*************
function f3(a)
	print(type(a))
end
f3(12)
f3("nmb")
f3(true)
--参数个数不匹配只第一个有用，无参数返回nil
f3(1,"123",true)
f3()

--有返回函数*************
function f4(a)
	return a,"任意",true
end
tmp=f4(1)
print(type(tmp))

--多返回值，只需要用多个变量承接
function f5(a)
	return a,"任意",true
end
tmp0,tmp1,tmp2=f4()

print(type(tmp0)..type(tmp1)..type(tmp2))


--函数类型*************
--函数是一个类型
f6=function()
	print("function的类型是")
end
print("function的类型是什么呢!!!"..type(f6))


--函数重载*************
--函数名同，参数 类型 不同 ，或者 参数个数 不同
--遗憾的是，lua不支持！！！重载，最后一个申明的同名函数会重写函数
f7=function()
	print("无参数f6")
end
f7=function(str)
	print(srt)
	print("有参数函数")
end
f7()
--变长参数*************
function f8( ... )
	--变长参数使用，要使用表存储住参数，否则无法使用
	arg={...}
	for i=1 ,#arg do
		print(arg[i])
	end
end
f8(1,3,7,"asdf",true)
--函数嵌套*************
--函数里面声明函数
function f9()
	--不要使用函数式申明，使用变量式申明
	f10=function (  )
		
		print()
	end
	return f10
end
f10=f9()
f10()

--闭包*********
function f11(x)
	--改变传入参数（临时变量）的生命周期
	return function(y)
		return x+y
	end
end
--若无闭包，则此处的10 用完后就丢弃，但闭包改变了生命周期，使得print能继续使用 10 这个参数
f12=f11(10)
print(f12(5))