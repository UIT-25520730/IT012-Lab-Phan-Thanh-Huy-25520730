# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"
.text
.globl main
main:
    li   $v0, 4
    la   $a0, prompt
    syscall

    li   $v0, 5          # doc kWh, ket qua o $v0
    syscall

    # >>> dat tham so va goi tier
    move $a0, $v0        # $a0 = dien nang (kWh)
    jal  tier
    move $s0, $v0        # luu bac gia sang $s0 truoc khi goi syscall in chuoi

    # >>> in "Bac: " roi in ket qua cua tier
    li   $v0, 4
    la   $a0, msg
    syscall

    move $a0, $s0
    li   $v0, 1
    syscall

    li   $v0, 4
    la   $a0, nl
    syscall

    li   $v0, 10
    syscall

# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
    # >>> xac dinh bac theo Bang 2
    slti $t0, $a0, 101   
    bne  $t0, $zero, tier_1

    slti $t0, $a0, 151   
    bne  $t0, $zero, tier_2

    slti $t0, $a0, 201
    bne  $t0, $zero, tier_3

    li   $v0, 4       
    jr   $ra

tier_1:
    li   $v0, 1
    jr   $ra

tier_2:
    li   $v0, 2
    jr   $ra

tier_3:
    li   $v0, 3
    jr   $ra