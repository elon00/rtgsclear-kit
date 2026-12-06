import LeanVerify.Transitions
namespace LeanVerify
def rtgsclear_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rtgsclear_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
