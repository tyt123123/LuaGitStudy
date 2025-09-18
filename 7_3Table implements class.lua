--表实现类*******************************
--lua中的模拟类更像是C#中的静态类
Student={
	--成员变量
	age=18,
	name="nmb",
	gender="直升机",
	--成员方法
	study=function() 
		--这样写的age是全局变量
		print(age)
		--这样写的age是“类”变量,指定表名.属性/方法
		print(Student.age)
		print("要学习")
	end,
	speak0=function(t)
		print(t.name)
		print("说话方法0")
		end
}
--调用******************************
print(Student.age)
Student.study()
--在表外申明变量或者方法
--申明方式1
Student.eyes=2 
Student.speak1=function()
print("说话方法1")
end
--申明方式2
function Student.speak2()
 print("说话方法2")
end

--申明方式3(有了一个默认参数，这个参数是自己)
--lua中的self关键字，表示默认传入的第一个参数的代表
function Student:speak3()
	print("说话方法3")
	end

function Student:speak4() 
	print(self.name.."说话4")
end
--调用有参数方法——————————————————————————————————
Student.speakparm=function(t)
print("这是有参方法")
print(t.age)
end
--点和冒号的区别————————————————————————————————
--点使用，需要指定参数
 Student.speakparm(Student)
 --冒号使用，把调用者当第一个参数传入方法内
 Student:speakparm()
Student:speak4()
Student.speak4(Student)

--表的公共操作*******************************
t1={
	{name="cnm",age=18},
	{name="cnm1",age=181}
}
t2={name="cnm2",age=182}

--插入————————————————————————
print(#t1)
table.insert(t1,t2)
print(#t1)
--删除指定表的,指定位置的元素，会删除最后一个索引的元素——————————————————————
table.remove(t1)
table .remove(t1,1)
--排序(默认升序)——————————————————————————————————
t3={2,5,1,9,4,9,8}
table.sort(t3,function(a,b)
	if a>b then
	return true
	end 
end)
for i,k in pairs(t3) do
  	print("a的键"..i.." ;a的值"..k)
  end
--拼接（用于拼接表中元素，返回值string）
t4={"23","sadf","789"}
str=table.concat( t4, "*&*& ", start_index, end_index )
print(str)

