package cc.mrbird.febs.common.interceptor;

import cc.mrbird.febs.common.utils.CurrentUserUtil;
import cc.mrbird.febs.system.domain.User;
import com.alibaba.fastjson.JSONObject;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * 业务接口写操作权限校验。
 * <p>
 * 规则：
 * 1. 只拦截 /cos/** 的写请求（POST/PUT/DELETE）；
 * 2. 白名单内的业务入口，登录用户都可以写（报修、领用申请、评价、投诉、通知已读等）；
 * 3. 其余写操作（新增楼宇/房屋/设备、派单、删除等）仅管理员可执行。
 */
@Component
public class CosWritePermissionInterceptor extends HandlerInterceptorAdapter {

    /**
     * 业主 / 维修工也需要写入的业务入口
     */
    private static final String[] MEMBER_WRITE_WHITELIST = {
            "/cos/repair-info",     // 业主报修、维修工更新工单状态
            "/cos/goods-request",   // 领用申请
            "/cos/evaluate-info",   // 业主评价
            "/cos/complaint-info",  // 业主投诉
            "/cos/notify-info",     // 消息已读
            "/cos/pay",             // 支付回调
            "/cos/stock-out",       // 维修工领料出库
            "/cos/owner-info",      // 业主维护个人资料
    };

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        String uri = request.getRequestURI();
        String method = request.getMethod();
        if (!uri.startsWith("/cos/")) {
            return true;
        }
        if (HttpMethod.GET.matches(method) || HttpMethod.HEAD.matches(method) || HttpMethod.OPTIONS.matches(method)) {
            return true;
        }
        for (String white : MEMBER_WRITE_WHITELIST) {
            if (uri.startsWith(white)) {
                return true;
            }
        }
        User user = CurrentUserUtil.getCurrentUser();
        if (user == null) {
            writeJson(response, 401, "登录已失效，请重新登录");
            return false;
        }
        if (!CurrentUserUtil.isAdmin(user)) {
            writeJson(response, 403, "无权限执行该操作，请联系管理员");
            return false;
        }
        return true;
    }

    private void writeJson(HttpServletResponse response, int code, String message) throws Exception {
        response.setStatus(code);
        response.setContentType(MediaType.APPLICATION_JSON_UTF8_VALUE);
        response.setCharacterEncoding("UTF-8");
        JSONObject body = new JSONObject();
        body.put("code", code);
        body.put("message", message);
        response.getWriter().write(body.toJSONString());
    }
}
