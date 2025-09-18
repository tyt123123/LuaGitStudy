--循环语句*************
--while循环语句*************
--while 条件 do 执行
num=10
while num>=0 do
	num=num-1
	print("while"..num)
end

--repeat until（对应 do while）循环语句*************
--repeat 执行 until 终止条件
num1=10
repeat
num1=num1-1
print("do while 循环"..num1)
--结束条件，不同于C#的while后填开始条件
until num1<0

--for循环语句*************
--for 初始值，目标值，步进量 do 执行
--第三个参数是步进量，可以不写，默认+1
for i=5,0,-1 do
	print(i)
end