Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271698;
	b=Wl2UOyPg26ph1qDFCcKmCsFNV7NvQY7wLvLO8qpBwPWP1n+16zrqj5nA13S5DfEzz8bw
	 HABTbkOyazCX4T8ey5kOPh1pEpOc1RtVbv/gcqAC5uLrxOnE1k/FEthVtExukWLoXz5EN
	 RUDvkziD1yWB5CDLmc8OrHk52wDi5EAa5ojH1clb6XBqgQykfx99UPweIxRUTXB8Laz+b
	 doVy1Y7DPu83dHHLf1OV1T6ttFxIg7XSuzTwB5w5DVJ+D9wzeYP4bWNXRIDyS6A4KnVNs
	 s6bstkXkqwuHgtUWkRSMrM/dnreYyg35McclZvoPKs95cvn8BPRlfbmiYW3571kEiyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cKNO1DuhcKbNRQo55onoUK2KnZTIsnrzsayrp2egDes=;
	b=q732fqb4Eus+tTcrSPSPCh28PCgMiQIsZjXN01RNg7flGQU41jNA+5giXDK7WNXcMvoO
	 Va47xvcc9IEQuhqqFGcQNhttCBpOi8MMaugHswafK2XfOXoy29m7uouCzJHmbVkeqepbC
	 hiqCXXIoNsqjosUbq+WeqJk95UYJZeuSjMeYNcuU+hoMSbOh4RaXZG6Ssir1HuyqjGGRZ
	 nWalaj+0Adnqji84AcdcYma/m6QSXHn5tdMvphA2Ko68kocul0TqVuw8Sa7vUsmZxR6ek
	 jNatvEoJIa3/CagydT8n5iEYu6VkoNzsN8D8vOZd6ioxh8irkDQQ4FpQVlPZDpYDFCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8LJptyd;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF90606A31F
	for <ntb@lists.linux.dev>; Sat, 26 Dec 2026 07:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF90606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8LJptyd
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so3087937f8f.3
        for <ntb@lists.linux.dev>; Fri, 25 Dec 2026 23:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271696; x=1798876496; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKNO1DuhcKbNRQo55onoUK2KnZTIsnrzsayrp2egDes=;
        b=z8LJptydjZjikZZ5HwhMupQNqK2rDwnvC0nIG6FVcPsbJ1Nrm9A3a82PelbfuiaGvu
         RNuEsYY1b60yv22iGT+oMQ4CThIljEKdM1Hv6cokFQ+fGVC6nYVoH8NV/DDY1SgMewH2
         i2IULp+cqbi3E9HLiDOFyj1BhkWc5tBBO0tVdBCKmrD7AVSt+Hfi2G5T8KGtQA0zvN8X
         vBhMucqJ2NnLMyR3OBo5Lm4rwA9kpwXQNDKYjLvgiEfoYP6SBuItt4atCGuD0jdY6DsV
         Su85cW33vkVWafR4yEb1ZIMP5FUyE9zW4eTE1VH2yfrdhmpSdc61rSePxLBDJhGtw0RJ
         6f2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271696; x=1798876496;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKNO1DuhcKbNRQo55onoUK2KnZTIsnrzsayrp2egDes=;
        b=zXisaka/tO7VGdom5Ll/mF5iIm09Qn6pshC5l6OxhNr7iF0fOr24A0SwqmSN5RX9XY
         SZ2Q+VhQW7WgJmKWpVHXbxuT55lXOzR/IHnRd4jdTg2W3TmkJp6RNn1OFLAxCGtr7Nq3
         ylaDY/oy2+VjJWdqUTjAapyRqCJW0nR3il6KEJcGXKcQ71plTdjFaiZ4IMRJ20WEiLOt
         garOtg+nYbf3H12YF82pwzIfV/hJ5uzVaL86Qv+hBv1cMf4vNSb9NPl3Adv9QpJbL0rB
         lVGvsEXOusQQgiAxrtfrQ3cFKwV+ZHM/T9eVUCDlGaE+nYv4QUmT7y2iImm2pnk81YKi
         OS5Q==
X-Forwarded-Encrypted: i=1; AL+hErGnPi9edw7jVnKsFJJ6L45ioHyuJGsQlqf8xiX/qv8JQf1nuY4tAmQzmTaUgYkZjc44uVw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGyNb4VtqO5gtMMs4uoi5VVFn6H+YCuUikr/UayklZ5TnNiWtNw
	IKunytRduIBiG0739e86qb9ZapdsWzlatvScsDIRDLX2eQVOO6l0M94C
X-Gm-Gg: AZFdTZeUWc5SPcPML4jadR2ENi6vRDBBJIcm7ePcucnOSb40WvEUvWvhAApyyhbwmuL
	sDHbABbBvgkQK6dle8DC5hQ8uRrl47cad7/D0X30kQsI4+8fRELuyqNNOwyMpbuQCBJjqchLQmX
	35/DvX98NIhcGmI/huvfhRxpR9ZN84D+iZ9bHUrJ0lOeVMT32unXV2QdwPM7OPwR9adJrHrqO2J
	DEPKQsEoz13FNR1T+7S9oD4oB88FfTrru/r80p7EROu2iMM7RBmMSBxEDVZhNncN5ikVKIuY0pl
	yVlsXYgkke2N0Il8OGVwZbH+b51/I9qpmJqOVw7uAHzGMOMN6Lcd4R6f1gu4CfSvhWAy7nAESho
	N2fudsyiXVS7uxwBsiyjHLj2lWTXnn2l8smOnWQ4AADbkXbottr2zcU3D+JWI2zuNtIMPBqp7HL
	phWsD7ulQKv7JCRn/WbV3JN0uVQDhOnPu81jHI1y3/fcTCz/rpWf8KpGSJ57K5tKNMgGs+4a5dG
	xAtf3v9WzfJynqniaY7NTBg6QYgITIX7sjgcRKNJGFIYpyOdfiNw5p5pyuAPT47cMqfqMkw4CVp
	KZwOTWT17SCcriDNPjcXUA6uY1Wf3Tkm8+79jjuEgQptULeKei++ypp6wtQkNPTwYGLLTONpuj0
	u4XcV/vaPXE9/rHDYKxXLYSVHSfnFlQPedNoIRypu6B5gz9JBDdXP17fv165JpDdMotW2XcRgz0
	GX+YATjr8wAh4X+u/BqsIIk7JWj5eNK2OlAls=
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr216540295e9.15.1798271696102;
        Fri, 25 Dec 2026 23:54:56 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm396521875e9.1.2026.12.25.23.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:54:55 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
	ntb@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] selftests: ntb: two fixes for ntb_test.sh
Date: Sat, 26 Dec 2026 10:54:44 +0300
Message-Id: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Two small, independent fixes for the NTB selftest script, ntb_test.sh.

Patch 1 makes the MSI test wait for the interrupt it triggered, instead
of reading the count once and failing when the interrupt is a little
late.

Patch 2 fixes a typo in the check for -C. Because of it the exit trap
was never installed, and after a failure the module in use stayed
loaded.

The series is meant for Jon's NTB tree. It is based on ntb-next and
applies without any other series, but see [2] below for the merge order.

Tested only on a virtual NTB device in QEMU (qemu-ntb [3], both ends in
one guest, Linux 7.3.6), not on real hardware. The script file is the
same in 7.3.6 and in ntb-next. The -r option (remote host over ssh) was
not tested.

Two ntb_tool fixes that are already on the list matter for testing this:

 - Without "ntb: ntb_tool: accept hexadecimal addresses in peer_mw_trans
   again" [1] the script stops with an error in its first memory window
   test. The full runs (-p 20 -d) were done with [1] applied to
   ntb_tool, and passed.

 - Without "ntb: ntb_tool: fix use-after-free of memory window debugfs
   files on remove" [2] removing ntb_tool after such a failure oopses.
   Today that happens at the start of the next run; with patch 2 it
   happens when the failing run exits. With [2] applied, the failing run
   removes the module cleanly.

It would be best to have [2] in the tree before patch 2.

[1] https://lore.kernel.org/ntb/20261201161658.6286-1-kaynak.oguzhan0@gmail.com/
[2] https://lore.kernel.org/ntb/20261126031954.168544-1-kaynak.oguzhan0@gmail.com/
[3] https://github.com/oguzhankynk/qemu-ntb/tree/v1.3.0

AI (Claude) was used to write the patches and to write and run the tests.

Oguzhan KAYNAK (2):
  selftests: ntb: wait for the MSI before checking the count
  selftests: ntb: fix the check for -C so that the exit trap is set

 tools/testing/selftests/ntb/ntb_test.sh | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)


base-commit: 0aa2e6bc39f17e1199345aaf21278e3ea25e6036
-- 
2.34.1

