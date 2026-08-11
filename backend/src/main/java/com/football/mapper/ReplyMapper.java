package com.football.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.football.entity.Reply;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import java.util.List;

@Mapper
public interface ReplyMapper extends BaseMapper<Reply> {
    @Select("SELECT * FROM replies WHERE discussion_id = #{discussionId} ORDER BY created_at DESC")
    List<Reply> findByDiscussionId(Long discussionId);
}