------------Ipairs----------------
local t={1,2,3,4,5}
for k,v in ipairs(t) do
    print("t表IPairs"..k,v)
end

local t1={[0]=0,[1]=1,[2]=2,[8]=3,[4]=4,[5]=5}
for k,v in ipairs(t1) do
    print("t1表IPairs"..k,v)
end
for k in ipairs(t1) do
    print("t1表Pairs 键"..k)
end
local t2={a=1,b=2,c=3,d=4,e=5}
for k,v in ipairs(t2) do
    print("t2表IPairs"..k,v)
end
--Iparis 迭代器只办理大于0的索引,索引不连续停止遍历
------------Ipairs-----------------
---
---
-------------------Pairs-----------------------------
local tPairs={a=1,b=2,c=3,d=4,e=5}
for k,v in pairs(tPairs) do
    print("tPairs表Pairs"..k,v)
end
for k in pairs(tPairs) do
    print("tPairs表Pairs 键"..k)
end
local tPairs1={1,2,3,4,5}
for k,v in pairs(tPairs1) do
    print("tPairs1表Pairs"..k,v)
end
for k in pairs(tPairs1) do
    print("tPairs1表Pairs 键"..k)
end
local tPairs2={[0]=0,[1]=1,[2]=2,[8]=3,[4]=4,[5]=5}
for k,v in pairs(tPairs2) do
    print("tPairs2表Pairs"..k,v)
end
for k in pairs(tPairs2) do
    print("tPairs2表Pairs 键"..k)
end
--pairs 迭代器,遍历不规则表,可以得到所有信息
-------------------Pairs-----------------------------