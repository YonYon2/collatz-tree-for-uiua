# Experimental!
# odd numbers 1-N
OddRan ← +₁×₂⇡⌊÷₂+₁
# odd numbers 3-N
TriRan ← +₃×₂⇡⌊÷₂-₁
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
# what to do if y is not in tree
YNotIn ← ()

# give N and tree is returned as a map
GenColBranches ← (
  # odd roots as keys and doubling sequence for values
  ⊓TriRan∧insert⤙⟜⍚≡(×Ptoo+1⌊°ₑ₂⤚÷)⊸OddRan˜∘[]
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
⊓TriRan∧insert⤙⟜⍚≡(×Ptoo+1⌊°ₑ₂⤚÷)⊸OddRan˜∘[] 10
