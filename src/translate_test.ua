# Experimental!
# range of even numbers 1-N
EvenRng ← +2×2⇡⌊÷2-1
# range of odd numbers 1-N
OddRng ← +1×2⇡⌊÷2+1
# range of odd numbers 3-N
TriRng ← +3×2⇡⌊÷2-1

# returns its predecessor root (y) and index in its seq
YI ← ⊃(÷°⋯)(⊢⊚)⬚0×∩⋯+2°⋯¬ ⊸⊸⋯ +1×3

⊙(˜∩∘≡/⍚(¤◌) ⍉⊸˜⊟)⤙≡(+1⌊°ₑ₂⤚÷)⊸OddRng˜∘[] 1e3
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

⤚≡(+1⌊°ₑ₂÷)⊸OddRng 100
⊃(˜map⊙⋅∘|≡⍚¤⋅∘) ⊃⊛◴
⊙(˜map⇡⊸⧻)
# to insert into map: insert <Arr> ⊸⧻ <Map>
◌◌
⊸≡⍚⋯⇡1e6
⤚map
Key ← □⋯1e5

⊓(⍜now(getKey))(⍜now(⊚⌕Key))
