package com.javaweb.batdongsan.api;

import com.javaweb.batdongsan.model.request.authentication.*;
import com.javaweb.batdongsan.model.response.ApiResponse;
import com.javaweb.batdongsan.model.response.authentication.*;
import com.javaweb.batdongsan.service.AuthenticationService;
import com.nimbusds.jose.JOSEException;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.text.ParseException;

@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
public class AuthenticationController {

    private final AuthenticationService authenticationService;

    // ======= LOGIN =======
    @PostMapping("/log-in")
    public ResponseEntity<ApiResponse<AuthenticationResponse>> authenticate(@RequestBody AuthenticationRequest request) {
        try {
            ApiResponse<AuthenticationResponse> response = new ApiResponse<>();
            response.setResult(authenticationService.authenticate(request));
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(ApiResponse.<AuthenticationResponse>builder()
                            .message("Tài khoản, mật khẩu không chính xác hoặc tài khoản đã bị khóa!")
                            .build());
        }
    }

    // ======= LOGOUT =======
    @PostMapping("/log-out")
    public ApiResponse<Void> logout(@RequestBody LogOutRequest request) {
        authenticationService.logout(request);
        return ApiResponse.<Void>builder()
                .message("Đăng xuất thành công")
                .build();
    }

    // ======= CHECK TOKEN VALID =======
    @PostMapping("/valid-token")
    public ApiResponse<IntrospectResponse> validToken(@RequestBody IntrospectRequest request) {
        ApiResponse<IntrospectResponse> response = new ApiResponse<>();
        response.setResult(authenticationService.validToken(request));
        return response;
    }

    // ======= REFRESH TOKEN =======
    @PostMapping("/refresh")
    public ApiResponse<RefreshResponse> refreshToken(@RequestBody RefreshRequest request)
            throws ParseException, JOSEException {
        return ApiResponse.<RefreshResponse>builder()
                .result(authenticationService.refreshToken(request))
                .build();
    }
}
