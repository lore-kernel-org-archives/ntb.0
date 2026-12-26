Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271700;
	b=x9emxACJf5+a/+OY4n++fEEXtwmBRgCdDcNx1Sq3MhGPhNddgb8znhS1dXjAKRsPvDKe
	 Bcl87Yu7OgGWDzLya6X9h4urfRkD0Hwg508UFJ1aBBX8zdr3D8DmcrQ65RjFaVe9Jn1j3
	 ALoTMLCVZuyXsxIaGCJ73G26PM02v6BZwFK+4zH2w7ZfZHAQV1zGJWTQiARAeo5+LVB5Z
	 06W4H0JvgwLkisbezK9ouMN3JrCwrcgDtYvzZZywrySLdSpd6vbYYahAQkyk1XneVHdvs
	 aFoSlHBQshLZmdYiAIw33HJNI3B9OH8iH8GqFwHtVqcTVsVxMrgXbJKoKj2u1gxgSgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=is4Cia9hze++46UDio+bwNLCrgK86A3jg0nVl0w58fc=;
	b=cRB++OrTeieHcJN8Ynix/RtIP0AiDIPFGZZhIYWVDRtWOliHm0kQXcgo18Ut9t5eEyMC
	 v2Vo8XstRY6MAJKsYhZOaeR5Y2bjbz9jBe9WR/3h7p5H7G2h7Vq9/th1NcnVMvNNQNdy+
	 mFHhFDM+kBxykUEPjMYjGg3XtlTbmPj84jODKOtFmME2deGUds2XqTVk/2fKf3ZSriz0i
	 JSCe+OdzzTDJKoCljF13iEoJHgsYQh1g5rqe9puELuthZNxKw3buvStHTrqw9sSVwQFX8
	 NGzItiQi3QJ9IbUzXwrcy/FX35HttcHuuPXNOYL1UohweqZj+jodeG+NBISCivRA6ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvZQh18S;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5F0606A31F
	for <ntb@lists.linux.dev>; Sat, 26 Dec 2026 07:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB5F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvZQh18S
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so35630045e9.3
        for <ntb@lists.linux.dev>; Fri, 25 Dec 2026 23:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271698; x=1798876498; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=is4Cia9hze++46UDio+bwNLCrgK86A3jg0nVl0w58fc=;
        b=PvZQh18SNcOYU6vTMr2kUepShvP5nKYHJFwCd8HKLDpixJJXDfYCJsigH5+Ki+Q9mb
         IppoYkQrB2Uz4i3471RYnk2Fsd7dYQnHY9q86l5G6H+zVMU7RE+GQ5/Yd8gWfmFAWB9X
         53rtTmeOSCLYNcMceRtYHXkTSiNv2ddXsezCLc0j3GqOMVWyPJUjD1R946gm3Y3zoHsR
         YeS7fGwYWGDsHKMSumAutsrp87iYd8wyF35GdyYOhJt1SGG5Hp/uGhpIzXbWqvLbsLq/
         tUWNnx06iOvShl3J5VxGu7cRSNmVKi63DrqfqevO2ycN8CcSCzLogck4x1ApPa5EnMse
         YuRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271698; x=1798876498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=is4Cia9hze++46UDio+bwNLCrgK86A3jg0nVl0w58fc=;
        b=rRKB3DbKOJYFZ7IYT6uXDixdtwOOfaIjTEuqqMl3IMyJZwXsTkaHZnh5Oodmk6iPxD
         LOx9WReEBaIAmnmZU3tLKViGb1h4MydLquzJjftTRHsGmEIdn8TMkWEdq/YU0DiNpOT1
         XTBS77pXQkiR/EVpWSyNa02D7SpM6bLr0MCIkU4yxuUyiab3kfyVjthyGUiNPoztVslJ
         58p9c6I3yvkseDJijKa+WKd7+WGeJImNpbmCEfgD2mF6Go0bRLWpsNqBWXS5g8tIyN2t
         reUtN6T3oBTOpS7xeivYP3dajsZGEkQ6/q3BIFybVKidK1IOFay7xS7gbkk5Sjhgj0gT
         bgbw==
X-Forwarded-Encrypted: i=1; AL+hErEUPumbkuTM65cD/PGuvXLjMpWbv2EJVk7WfOYkdeXasNXPODKObOPhE8QuR0fsuHymvt8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGzHD+UIrRXEhLoINA3q5E5MriNhwATXqSfPqlQ3WBKtlMyZ0Va
	uTebx8HQGRp5GiVNEOL1XqrcPRGm2pR6jDfjClGhLLHh7LflhDfU7HNF
X-Gm-Gg: AZFdTZeNhovvQZRF+QCv4DpV4oUyM3gV8gMQF2rL0lkp9ncp9k66Ne/ezB+NhmU9jkA
	hfv38GGK2w1Mgpj9XBWppFpcTRPvzZm4JiO/buHDLSrOTBHOjh+vQb+BQgfw/c/nv+lRl1pZJ7a
	JQvb1mKzJsJ0ej9eRE26+V5NQd63EAN/tKWPWqYNVloVu6II4qozME5JcxSCFJpH/58Yk4kt1fA
	/VtbLMJZ8JFtN++PfzZ/ypDc3xu2TQxXHnd5OCV/EZzZMPhXNLR2DsQZrpcvZkIjRV+VwT/sJv6
	/LrzKG2xywiI+VMbWCdJKL2U3nXpJDLzd8o4iKFGBTcFwMitnMZRY7Iz6fMxaFuczIYyUfR0Cjx
	z5u6Yog8w/M6xqJ9H2LHz/nFws5DXovS4zIodsRblZp85D0pVJTIyCVrhmNpCmlTdQQZAAwkPYc
	ITTD9xUGLkFOhDg6lgx3OxyAsxymarl2QFCshbRL0i1cZ2QiJ2DwkOxqvLwd/rY8Pcukqwj4E3j
	MrciPu6W5IXZUCs5cBquFSXLOYOqFCY+zm+qz+k8WzqhWyDpkyoci+chqscf0R6AOE/TkjIvurY
	px7uWQawS2T87xlbodSaG1tOgB/kJS1BDR3bZ/n7UTQM8TZjVBDDwayQYs6gkpATBGpIwQJIwiL
	7L0xMIYpyhdW49Vtm63SPyr3oxTpiXaqrtJjY2S2hj2z9mAuPVbRLflkUMR1dzCnAPUTAwtmX0g
	JBEWx3WlYvDwojRbi5h3l1NIVfjE4MBT/ukA==
X-Received: by 2002:a05:600c:1f94:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bdcf8c07b5mr220434225e9.17.1798271698320;
        Fri, 25 Dec 2026 23:54:58 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm396521875e9.1.2026.12.25.23.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:54:58 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
	ntb@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] selftests: ntb: fix the check for -C so that the exit trap is set
Date: Sat, 26 Dec 2026 10:54:46 +0300
Message-Id: <20261226075446.55545-3-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
References: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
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

The script is meant to unload the NTB test modules when it exits, unless
-C is given. The check for that reads "$$DONT_CLEANUP", which the shell
expands to its process ID followed by the text "DONT_CLEANUP". This is
never empty, so the trap is never installed, with or without -C.

When all tests pass this does not show, because each test unloads its
own module at the end. After a failed or interrupted test the module in
use stays loaded, until something else removes it, such as the cleanup()
call at the start of the next run.

Test $DONT_CLEANUP instead.

If a memory window test fails with a window still set up, cleanup() on
exit now removes ntb_tool in this state. That oopses without "ntb:
ntb_tool: fix use-after-free of memory window debugfs files on remove",
which is on the list. The bug is in ntb_tool and is not new: without
this change the next run of the script hits it, in the cleanup() at its
start.

Tested in QEMU, with that fix in ntb_tool: after a failed test the
module is now unloaded and the exit status is kept, and with -C it stays
loaded. After Ctrl-C or SIGTERM in the pingpong test the module is
unloaded too.

Written with an AI coding assistant (Claude).

Fixes: a9c59ef77458 ("ntb_test: Add a selftest script for the NTB subsystem")
Link: https://lore.kernel.org/ntb/20261126031954.168544-1-kaynak.oguzhan0@gmail.com/
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 tools/testing/selftests/ntb/ntb_test.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ntb/ntb_test.sh b/tools/testing/selftests/ntb/ntb_test.sh
index 321fe0603169..fa5837195ade 100755
--- a/tools/testing/selftests/ntb/ntb_test.sh
+++ b/tools/testing/selftests/ntb/ntb_test.sh
@@ -601,7 +601,7 @@ function cleanup()
 
 cleanup
 
-if ! [[ $$DONT_CLEANUP ]]; then
+if ! [[ $DONT_CLEANUP ]]; then
 	trap cleanup EXIT
 fi
 
-- 
2.34.1

