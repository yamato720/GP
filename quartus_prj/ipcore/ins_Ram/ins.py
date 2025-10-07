instruction = [
    ['b010000','d12','d12','b00', 'd9'],    # 设置额外偏置
    ['b010010','h00','h00','b00', 'd190'],  # 同时设置自定义累加和输出地址
    ['b010010','h44','h7A','b10', 'd190'],  # 同时设置自定义累加和输出地址
    ['b100000','d0','d83','b00', 'd9'],     # 普通点积
    ['b100001','d0','d84','b00', 'd9'],     # 上一结果累加
    ['b100011','d0','d85','b00', 'd9'],     # 自定义上一结果累加
    ['b100000','d0','d86','b00', 'd9'],     # 普通点积
    ['b010100','hAB','h85','b00', 'd200'],  # 写Ram 134.67
    ['b010100','h43','h06','b11', 'd200'],  # 写Ram 134.67
    ['b010101','h8F','h5C','b00', 'd220'],  # 写Ram写结果地址 35.89
    ['b010101','h42','h0F','b11', 'd230'],  # 写Ram写结果地址 35.89
    ['b000000','d200','h0F','b11', 'd230'], # 结束
    ['b000000','d200','h0F','b11', 'd230'], # 结束

]

def convert_part(part, target_bits):
    """根据前缀和指定位数转换元素"""
    prefix, value = part[0], part[1:]
    if prefix == 'b':
        return value.zfill(target_bits)  # 直接补零到目标位数
    elif prefix == 'd':
        decimal = int(value)
        return bin(decimal)[2:].zfill(target_bits)  # 十进制转二进制补零
    elif prefix == 'h':
        decimal = int(value, 16)
        return bin(decimal)[2:].zfill(target_bits)  # 十六进制转二进制补零
    else:
        raise ValueError(f"未知前缀 {prefix}")
    
binary_list = []
hex_list = []

for inst in instruction:
    # 按规则转换每个部分
    part1 = convert_part(inst[0], 6)    # 第1元素→6位
    part2 = convert_part(inst[1], 8)    # 第2元素→8位
    part3 = convert_part(inst[2], 8)    # 第3元素→8位
    part4 = convert_part(inst[3], 2)    # 第4元素→2位
    part5 = convert_part(inst[4], 8)    # 第5元素→8位
    
    # 拼接为32位二进制
    binary_str = part1 + part2 + part3 + part4 + part5
    # 转为8位十六进制（大写，补零）
    hex_str = format(int(binary_str, 2), '08X')

    if len(binary_str) != 32:
        raise ValueError(f"指令 {inst} 转换后长度错误")
    binary_list.append(binary_str + '  hex:' + hex_str)
    
    hex_list.append(hex_str)

for len in binary_list:
    print("二进制列表:", len)

for len in hex_list:
    print("十六进制列表:", len)


# 写入文件
with open("instructions.txt", "w") as f:
    for hex_val in hex_list:
        f.write(hex_val + "\n")

