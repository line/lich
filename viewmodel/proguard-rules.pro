# lich-viewmodel keys ViewModelStore entries by
# "lich:" + factory.javaClass.canonicalName, so every ViewModelFactory subclass
# must remain a distinct, stably-named class. Without this rule, R8 full mode
# horizontally merges the stateless companion factories into a single class,
# making all keys collide and returning the wrong ViewModel (ClassCastException).
#
# -keepnames (= -keep,allowshrinking) only pins the class *name*: it prevents
# renaming and class merging, keeps no members, and still allows unused
# factories to be removed.
#
-keepnames class * extends com.linecorp.lich.viewmodel.ViewModelFactory
