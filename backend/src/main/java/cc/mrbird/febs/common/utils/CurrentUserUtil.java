package cc.mrbird.febs.common.utils;

import cc.mrbird.febs.common.authentication.JWTUtil;
import cc.mrbird.febs.system.domain.User;
import cc.mrbird.febs.system.manager.UserManager;
import org.apache.commons.lang3.StringUtils;
import org.apache.shiro.SecurityUtils;

import javax.servlet.http.HttpServletRequest;

/**
 * 当前登录用户工具类。
 * 业务接口不应该信任前端传来的 userId，统一从这里取，防止改参数查看/操作别人的数据。
 */
public class CurrentUserUtil {

    public static final String TOKEN_HEADER = "Authentication";

    /**
     * 取当前登录用户，取不到返回 null
     */
    public static User getCurrentUser() {
        HttpServletRequest request = HttpContextUtil.getHttpServletRequest();
        if (request == null) {
            return null;
        }
        String headerToken = request.getHeader(TOKEN_HEADER);
        if (StringUtils.isBlank(headerToken)) {
            return null;
        }
        try {
            String token = FebsUtil.decryptToken(headerToken);
            String username = JWTUtil.getUsername(token);
            if (StringUtils.isBlank(username)) {
                return null;
            }
            UserManager userManager = SpringContextUtil.getBean(UserManager.class);
            return userManager.getUser(username);
        } catch (Exception e) {
            return null;
        }
    }

    /**
     * 当前用户是否管理员
     */
    public static boolean isAdmin(User user) {
        if (user == null) {
            return false;
        }
        String roleName = user.getRoleName();
        return roleName != null && roleName.contains("管理员");
    }

    /**
     * 是否业主（数据只能看自己的）
     */
    public static boolean isOwner(User user) {
        if (user == null) {
            return false;
        }
        String roleName = user.getRoleName();
        return roleName != null && roleName.contains("业主");
    }

    /**
     * 是否维修工（工单只看派给自己的）
     */
    public static boolean isWorker(User user) {
        if (user == null) {
            return false;
        }
        String roleName = user.getRoleName();
        return roleName != null && roleName.contains("维修工");
    }

    /**
     * 取当前用户 id，取不到返回 null
     */
    public static Integer getCurrentUserId() {
        User user = getCurrentUser();
        return user == null ? null : user.getUserId().intValue();
    }

    /**
     * 是否已登录（Shiro 视角）
     */
    public static boolean isAuthenticated() {
        try {
            return SecurityUtils.getSubject() != null && SecurityUtils.getSubject().isAuthenticated();
        } catch (Exception e) {
            return false;
        }
    }
}
