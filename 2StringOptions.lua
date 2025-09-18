--lua中的索引从1开始*************
--获取字符串长度,中文占三长度，英文一个
str = "你好"
print(# str)
print(#"55555")
--字符串多行打印
str6=str3

print(int1..str6)
print(srt5)
--占位符的使用规则和C语言一样*************
str7=string.format("我的目标是，月薪过%d",10000)
print(str7)
--其他类型转string*************
str8=tostring(int1)
print(type(str8))
--string 提供的方法*************
--1小写转大写,不会改变源字符串
--2大写转小写,不会改变源字符串
srt9="ABCdefGhiJKlmndef"
print(string.lower(srt9))
--反转字符串
print(string.reverse(srt9))
--查找字符串
print(string.find(srt9,"def"))
--截取字符串
print(string.sub(srt9,7))
print(string.sub(srt9,7,9))
--字符串重复
print(string.rep(str,int1))
--字符串修改
print(string.gsub(srt9,"def","@@@"))
--字符转ASCII
print(string.byte(srt9,9))
--ASCII转字符
print(string.char(65))