/// An item's id in this feature's own vocabulary: the flow's result once
/// it is saved, so the barrel exports it. Features never share types
/// (plan 01 §4.3).
///
/// An extension type: a `String` at run time, but not interchangeable with
/// other ids at compile time.
extension type const PurchaseId(String value) {}
