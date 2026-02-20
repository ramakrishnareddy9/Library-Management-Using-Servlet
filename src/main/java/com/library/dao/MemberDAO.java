package com.library.dao;

import com.library.model.Member;
import java.util.List;

public interface MemberDAO {
    void saveMember(Member member);

    void updateMember(Member member);

    void deleteMember(Long id);

    Member getMemberById(Long id);

    List<Member> getAllMembers();
}
