# Experimental!
# range of even numbers 1-N
EvenRng ← +2×2⇡⌊÷2-1
# range of odd numbers 1-N
OddRng ← +1×2⇡⌊÷2+1
# range of odd numbers 3-N
TriRng ← +3×2⇡⌊÷2-1
# powers of two array
Ptoo ← ≡(˜ⁿ2)⇡
# finding b & y
Setup ← (
  # b = 3x+1
  +1×3
  # m = b & (~b+1) //largest power of 2 dividing b
  °⋯⬚0×∩⋯+2°⋯¬⋯⊸⊸∘
  # y = b/m
  ⊸(⌊÷)
)
# better Setup
IYB ← (
  # b = 3x+1
  +1×3
  # m = b & (~b+1) //largest power of 2 dividing b
  °⋯⬚0×∩⋯+2°⋯¬⋯⊸⊸∘
  ⊸°ₑ₂
  # y = b/m
  ⊸(⌊⊙÷)
)

# for each odd root: [double_seq_len, fork1, fork2, ...]
# (ex. 5 might have, [4 3 13] meaning the seq is 5, 10, 20, 40
# and the forks 3 & 13 come from 10 & 40 in the seq)
# (ex. 3 would be, [3] so seq is 3, 6, 12 and no forks since
# 3 can't have any branches )
Entry ← (
  ¤◌
  # ⊸≠0⊸◿3
  # ⨬(¤◌◌
  # | ˜⊂≡(÷3-1)×⊙≡(˜ⁿ2)⊸⨬(⊙EvenRng|⊙(OddRng-1))=2
  # )
  # missing double_seq_len atm
)

# what to do if y is not in tree
YNotIn ← ()

# old way
# give N and tree is returned as a map
GenColBranches ← (
  # odd roots as keys and doubling sequence for values
  ⊙(˜∩∘≡/⍚Entry ⍉⊸˜⊟)⤙≡(+1⌊°ₑ₂⤚÷)⊸OddRng˜∘[]
  ⊓TriRng∧insert
  # below is for testing
  ◌
  # ∧insert 11_17_13 {11_22 17_34 13_26_52}
  17
  (
    # extend double sequence if y is in tree but not b
    ◡(°□⬚0get⊙⋅∘) Setup
    # ⬚0get
    ◡(¬∊⊙⋅∘)
    ⨬(⋅⊙⋅∘
    | (⟜insert⊙⊙⋅∘)˜∘□◌⍢(×2⟜˜⊂|◡(≥⊙⋅⋅⊙))×˜ⁿ2⊸⊃⧻⊢
    )
    # only keep y and tree
    # ⊙◌
    # ⍢(Setup|≠1)
  )
)
# GenColBranches 10
# ×˜ⁿ2⊸⊃⧻⊢[5 10] 5 40
# □◌⍢(×2⟜˜⊂|◡(≥⊙⋅⋅⊙))

# VVV Work to figure out Entry on an empty stomach🫩
# ⊙(▽⬚0↻¯⊓(˜⊡0_2_1|¬⊸◿2⇡))
# ▽⬚0↻¯⊓(˜⊡¯1_2_1_¯1_0_1◿₆|¬⊸◿2⇡)
# ◌⊸≠¯1
# ˜∘
# ⊙(≡≥)
# ⊙⊙(×2⇡⌈÷2)
# ⨬([]◌◌
# |
# )
# ×⟜⊸(≡(˜ⁿ2)+⊓(˜⊡ ¯1_2_1_¯1_0_1 ◿₆|×2⇡⌈÷2))
# ↙×IsInt⊸⊃⊢⧻
# ≡(÷3-1)
# ˜⊂

YIX ← (
  +1⊸×3                # b x
  ⊸⊸⋯                  # ~m b x
  ⊃(÷°⋯)(⊢⊚)⬚0×∩⋯+2°⋯¬ # y i x
)

⊙(˜∩∘≡/⍚Entry ⍉⊸˜⊟)⤙≡(+1⌊°ₑ₂⤚÷)⊸OddRng˜∘[] 10
?⊓TriRng∧insert
# ⊓TriRng(⍜(get1|⍚⍜↻↘₁ 1)∧insert)
◌
3
(
  YIX        # odd root to check, new seq len, fork to add
  ◡(has⊙⋅⋅∘) # check for existence
  ⨬(⟜insert⊙(⊂+1)
  | ◡(get ⊙⋅⋅∘) # get odd root info
    ◡(>◇⊢⊙⋅⊙⋅◌) # check if seq len needs to be extended
    
    ⨬(◌◌◌
    | ⊃(⋅⊙⊙⋅◌|◴⍆⊂⊙⋅⋅⊙∘)◇↘₁ # rearrange, insert X into sorted forks
      ⟜insert⊙(□⊂)         # join new seq len, put in tree, use new y
    )
  )
  # ⊃(has⋅⊙⋅∘|⊙⊙⊙∘) IYB
  # ◌
  # ◡(>◇⊢)⊃(get⋅⊙⋅∘|⊙⊙⊙∘)
  # ◌

  #
  # ⨬( # insert y since it is not in there
  # ˜insert⊙⋅⊙⋅∘◡˜Entry+1
  # | # if b not in seq, extend seq & forks
  #   1 100
  # )
)
# IYB 3
