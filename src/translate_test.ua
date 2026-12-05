# Experimental!
# range of odd numbers 1-N
OddRng ← +1×2⇡⌊÷2+1
# range of odd numbers 3-N
TriRng ← +3×2⇡⌊÷2-1

# returns its predecessor root (y) and index in its seq
YI ← ⊃(÷°⋯)(⊢⊚)⬚0×∩⋯+2°⋯¬ ⊸⊸⋯ +1×3

GenTreeMap ← (
  ⊙(˜∩∘≡/⍚(¤◌) ⍉⊸˜⊟)⤙≡(+1⌊°ₑ₂⤚÷)⊸OddRng˜∘[]
  ⊓TriRng∧insert

  ∧(◌⍢(
      ◡(has⊙⋅∘)YI      # if y exists in tree
      ⨬(⟜insert⊙(⊂⊸+1) # put y and branch in tree
      | ⊃(⊙⋅∘|⋅⊙◌)
        ⟜⍜get(
          # use I twice
          ⊙⊸∘
          # insert branch index
          ⍚⍜↘₁(⍆◴⊂)
          # if idx ≥ len, len=idx+1, else nada
          ⍚⍜↙₁(⨬(⊙◌|+1◌)◡≥⊢)
        )
      ) # y & Tree should be left on the stack
    | ≠1
    )
  )
)

GenTreeMap 10

GetPut ← (
  =0⊸⧻⊚◡⌕
  ⨬(⊙◌⊢
  | ⊃(⧻⋅∘)˜⊂◌)
)

# GetPut□[9] {[4] [2] [1]}
# GetPut□[1] {[4] [2] [1]}

GenTreeSet ← (
  ⤚≡(+1⌊°ₑ₂÷)⊸OddRng
  ↘1⊃(⤙˜map⊙⋅∘|≡⍚¤⋅∘) ⊃⊛◴
  ∧(◌⍢(
      ◡(has⊙⋅∘) YI
      ⨬(⟜insert⊙(⍜(⊙⋅∘|GetPut)□⊂⊸+1)
      | ◡(
          ⊙(⊸⊏get)˜∘
          ⊙⊸∘˜∘
          ⍚⍜↘₁(⍆◴⊂)
          ⍚⍜↙₁(⨬(⊙◌|+1◌)◡≥⊢)
          GetPut
        )
        ⟜insert˜∘⊃⊙⋅⊙⋅⊙◌⋅⊙⋅⋅⋅◌
      )
    | ≠1
    )
  )
)

GenTreeSet 10

# N=1e3           runtime (s)
# GTS             0.15000295639038086
# GTS (w/o Sort)  0.15000295639038086

# N=1e4
# GTS             2.3167130947113037
# GTS (w/o Sort)  2.3667140007019043

# N=1e5
# GTS             32.133975982666016
# GTS (w/o Sort)  34.93403196334839
