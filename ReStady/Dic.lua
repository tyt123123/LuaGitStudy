local dicc={}
--添加
dicc["key1"]="value1"
dicc["key2"]="value2"
dicc.key2="value3"
--# 两种形式添加都可以,但是点号形式添加的key不能是数字

--获取
print(dicc["key1"]) 
print(dicc.key2)
print(dicc[1])--nil,因为没有初始化对应键的 值
print(dicc.key3)--nil,同上

--删除
dicc["key1"]=nil
print(dicc["key1"])
--#置空可视做删除


for k,v in pairs(dicc) do
    print("键值便利"..k,v)
    print(dicc[k])
end
for k in pairs(dicc) do
    print("便利键"..k)
    print(dicc[k])
end
for _, value in pairs(dicc) do
    print("便利值"..value)
end
