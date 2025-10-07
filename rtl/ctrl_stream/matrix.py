import numpy as np
import struct

def float_to_hex(num):
    # 将float32转为4字节bytes，再转十六进制字符串
    packed = struct.pack('>f', num)  # 大端字节序
    return packed.hex().upper()


def generate_hex_matrix(rows, cols):
    """
    生成随机浮点矩阵并将其转换为十六进制表示
    :param rows: 矩阵行数
    :param cols: 矩阵列数
    :return: 十六进制字符串矩阵
    """
    # 生成[0,1)区间的随机浮点矩阵（参考网页6）
    float_matrix = np.random.rand(rows, cols) * 10
    matrix = float_matrix
    
    # 转换为十六进制字符串（参考网页9）
    hex_matrix = [[float_to_hex(num) for num in row] for row in float_matrix]
    matrix = [["%.6f" % float(num) for num in row] for row in float_matrix]
    return hex_matrix, matrix, float_matrix

def save_hex_matrix(matrix, filename):
    """
    将十六进制矩阵保存为txt文件
    :param matrix: 十六进制矩阵
    :param filename: 输出文件名
    """
    with open(filename, 'w') as f:
        for row in matrix:
            f.write(' '.join(row) + '\n')

def for_copy_hex_matrix(matrix, filename):
    """
    将十六进制矩阵保存为txt文件
    :param matrix: 十六进制矩阵
    :param filename: 输出文件名
    """
    with open(filename, 'w') as f:
        for row in matrix:
            for num in row:
                f.write(num + '\n')
            

if __name__ == "__main__":
    # 用户输入矩阵尺寸
    rows1 = 9
    cols1 = 9

    
    rows2 = 9
    cols2 = 9
    
    # 生成并保存矩阵
    hex_matrix_A, matrix_A, float_matrax_A = generate_hex_matrix(rows1, cols1)
    save_hex_matrix(hex_matrix_A, "hex_matrix_A.txt")
    print(f"已生成{rows1}x{cols1}矩阵，保存至hex_matrix_A.txt")
    
    save_hex_matrix(matrix_A, "matrix_value_A.txt")
    print(f"已生成{rows1}x{cols1}矩阵，保存至matrix_value_A.txt")

    for_copy_hex_matrix(hex_matrix_A, "matrix_A.txt")
    print(f"已生成{rows1}x{cols1}矩阵，保存至matrix_A.txt")
    
    hex_matrix_B, matrix_B, float_matrax_B = generate_hex_matrix(rows2, cols2)
    save_hex_matrix(hex_matrix_B, "hex_matrix_B.txt")
    print(f"已生成{rows2}x{cols2}矩阵，保存至hex_matrix_B.txt")
    
    save_hex_matrix(matrix_B, "matrix_value_B.txt")
    print(f"已生成{rows2}x{cols2}矩阵，保存至matrix_value_B.txt")

    for_copy_hex_matrix(hex_matrix_B, "matrix_B.txt")
    print(f"已生成{rows1}x{cols1}矩阵，保存至matrix_B.txt")

    result = np.dot(float_matrax_A, float_matrax_B)
    result_hex = [[float_to_hex(num) for num in row] for row in result]
    result_value = [["%.6f" % float(num) for num in row] for row in result]

    save_hex_matrix(result_hex, "hex_result.txt")
    print(f"已生成{rows1}x{cols2}矩阵，保存至hex_result.txt")
    save_hex_matrix(result_value, "result_value.txt")
    print(f"已生成{rows1}x{cols2}矩阵，保存至result_value.txt")


