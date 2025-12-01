import 'package:cfc_student_app/Models/Member.dart';
import 'package:hive/hive.dart';

class Dbfunctions {
  static late Box<Member> _box;
  static void init() {
    if (!Hive.isBoxOpen("members")) {
      _box = Hive.box<Member>("members");
    } else {
      _box = Hive.box<Member>("members");
    }
  }

  /// 🟢 Add a member
  static void addMember(Member member) {
    init();
    _box.put(member.id, member);
  }

  /// 🟡 Update a member
  static void updateMember(Member member) {
    init();
    _box.put(member.id, member);
  }

  /// 🔴 Delete a member by ID
  static void deleteMember(String id) {
    init();
    _box.delete(id);
  }

  /// 🔵 Get all members
  static List<Member> getAllMembers() {
    init();
    return _box.values.toList();
  }

  /// ⚫ Get member by ID
  static Member? getMember(String id) {
    init();
    return _box.get(id);
  }

  /// 🧹 Truncate all data
  static void clearAllMembers() {
    init();
    _box.clear();
  }
}
