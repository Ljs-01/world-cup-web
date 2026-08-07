package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.Reply;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import java.util.List;

@Mapper
public interface ReplyMapper extends BaseMapper<Reply> {
    @Select("SELECT r.*, u.username FROM replies r " +
            "JOIN users u ON r.user_id = u.id " +
            "WHERE r.discussion_id = #{discussionId} " +
            "ORDER BY r.created_at DESC")
    List<Reply> findByDiscussionId(Long discussionId);
}