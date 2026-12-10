-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233251TriangleStrip

theorem wishpool_solution : wishpool_target_prop := by
  have hcount : a233251Count = D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233251TriangleStrip.a := by
    funext n
    unfold a233251Count D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233251TriangleStrip.a
    apply congrArg Finset.card
    apply Finset.ext
    intro A
    simp only [Finset.mem_filter] <;> rfl
  unfold wishpool_target_prop
  rw [hcount]
  exact D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233251TriangleStrip.result
