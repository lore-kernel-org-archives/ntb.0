Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271699;
	b=Gto/gVC4lr+gECqXsq5gERZ11eam1PZQSQzVGE7u2QtOQPueOjY6NkbQt/A08iMG7e7N
	 UfhAHhc7ZT4FCsSXz1ZS5pIJoain6Z6klKv+4UcIp+9UpgwzxP1mJViHFhDigmnzS0Psb
	 N2cM4SYQKAasA3DEM6h7AYR6O+noLJTd8NlI5nvJsu1XJ5qTMuKyVL8ymWqMQHpZ0UkCN
	 RpFy436dpPiZCw4Yjb6S2D0QX+F2JtQ/+Ex4/JmcMVYQhY5iD2WbkANii0QuQO44xCv5v
	 1cgaa4cyjf/tvgpgfL1K8PEvkx8z+hcyAMo0VHXwQ/yKgsvHQ+Zi0RyFibKY9p9PwuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=93JHsBe823Vuxh+vBKSipx0w6pVdisTWvdsQm1SvQwg=;
	b=bM1yLMG0T6Z+e0GrDmEPUlTa24+ta/Db6ZVo+jBE9taNj2VNe8gzG9WfY/caOMO8Z024
	 uQpsa7ZrpoT5MxKGUnVuLIbdMryOumz9SkZm4Va1fLpCkoY6f4XJf9wjGztimR4Lo8fCR
	 6vI4fT8fWR7Y15zAV9w6+cFArT9YD/4w3MtE4yZBCpfhAAgbSTgtnjxn0RUuNzN4F2N/9
	 axqDBMCy4MeO1UHxACrsIEOH2XrKcA7sNzKgOTWWrsHZI5d1/KDaVGsT8JaH9uP64UaDM
	 Tav/vzwpIdnnkrJ8kUDmBzL+P8xUhBg+0iTcZIz25eiefAPuhtV8ppXuMu0yLThlu0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zppBjbHK;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE732606A324
	for <ntb@lists.linux.dev>; Sat, 26 Dec 2026 07:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE732606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zppBjbHK
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so33285785e9.2
        for <ntb@lists.linux.dev>; Fri, 25 Dec 2026 23:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271697; x=1798876497; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=93JHsBe823Vuxh+vBKSipx0w6pVdisTWvdsQm1SvQwg=;
        b=zppBjbHKkF4bmKNp4dBbkrd/XVmxRXJmAXtLiXLlJFBmfORlb5llk3gOmh7N6N5wPw
         NMxnZ8VSKAG8M+bWd2pviUQWiq6ARNTaBPi6fTdUk/XhTLjo7aQ0qw1OUK7yTBvP8uYf
         VsD6DPEMzqIJgN3Ubl0+Beic7iC8n+rwc4pUnLYBvWnMTFFD5WK6WtRTbhfvO1MnMiOG
         6a/w2oIYEEfmWjK5Oi5xCv+RwRXJ4QJ4Oudg8W2c1l+Z/Z7YgVb8qFkObDZ8FxK+nJuk
         DS9lCBET5nK6i/WgjAWp8S1UziNNLqzp921oV0k8zB1qagNWGUQyeuRt3oPuoHw1l3QC
         S6lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271697; x=1798876497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=93JHsBe823Vuxh+vBKSipx0w6pVdisTWvdsQm1SvQwg=;
        b=WfUMu+5dnGOf3JHHDKUkf7xia82kSE4N5SYTsnCvl0lF1HoGYobXHRtWtcHvcoKC5l
         +tZiZTWSsZj9TnZ+OECeQtrdL/5bEDJiA2YW8KVX2ND5ruSv3f2qXX+PNE3D0ITNrVEh
         PJ9Y9QEeRVptFqQSqvny5KenRrh54tDfu/gTXudB0+581WkO9X5d7FfqZy/m0tn7w6B5
         b2MDfAh816AxcNDzeEjcrajrl6ycdXWpE92RvwNVVLibG7BKjIRLkQM2ZbjMOd88CRZI
         6ckpc3wbXd6FzU1cUlWZNY3QJwz9RDxzr5L/q3AgKRu8RZXloPzGm5NGIDDQUjeeg4eA
         Fa/Q==
X-Forwarded-Encrypted: i=1; AL+hErFnwPKwKDtgKhBJZ0FHuKlr7bzkADIe3NWQfzpGArdMc1k4/sItW8M83j8Gx12rc7Sz+KA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEqumlCNgt+y8fptWtPbWN58WR/VLyxjxtO75s5bzHoXmNReux+
	jB4oEUbehZfs2NHxjJRZxlw/maUkiuPVt9Zoqm4yKTWJjabldffcI5wp
X-Gm-Gg: AZFdTZfokfF3Kb3+lJk5yfhmCBwTTV9C076Avx6lHhW2OG3GuBgfHRb3LKxMDedHOts
	8NUVNAOZSbHQgHzqZZov9Iq13oKP9qC75cmq0z99NK/wS78yJXSBBvNemmB2RARbsTsI4IwO7io
	fWG09lGGp7w7hcxv+puzJR/6XMCL3y0jUFH4bc7xjf1lM+JBYOIr5/AH1Gww1DoOVFSCVYzr8ru
	kMwrrQ43q2ivSIWfeclxYv9uiATLLrmNWZ8CyhyTG55C/yBO8hjsxnGyyK2/3q93ZAIF0FZvCnw
	yUwkkd7jRrgaixr7KwBTrz7JcLOff3MuNcMbkLbfultSveyJ/vzSh466V7UIIpAiwaO6gbt1bcw
	7kKsS2KwnqsGnb7UIBAAUwo61e5Qo5UlBammmbuepm/AYivOEW9TMqOMT5kx4ZvyPUSYOeAPLk1
	pv/lLfsZzyyvDKDyVLYD1hFbexwwhVKevWDh3icb2fb57ryxYyV9HwqLH1SiLbxOusC8QzX+Wu/
	WALf8itm0k113cHhFKOLVSBt/I8en614Bl3rLJJ+EAuAvJhkY82MDhmWePGsw0kkQQteOj7WJsN
	9yI/p6el5LqpNT5FAKZQpXk1EiMG6TTwWNhTmpapxtUwG6O09hVDjxboZ0t3HxraKe/4WSoYYca
	kWR4SMEzV1ybrJk5WKimWHMeXET3tikZXuiYHTF7Yrsg8+jqiubodF/Edqp1IvpbG+AUsXKH+EI
	2r0i85tyA57FWFbLulzhQCG8OcZpqvY7PBsZjjwhIl9YnSnW49HC2kaRE=
X-Received: by 2002:a05:600c:3e0e:b0:4bd:d23e:5aa3 with SMTP id 5b1f17b1804b1-4bdd23e5ed3mr214464735e9.15.1798271697212;
        Fri, 25 Dec 2026 23:54:57 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm396521875e9.1.2026.12.25.23.54.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:54:56 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
	ntb@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] selftests: ntb: wait for the MSI before checking the count
Date: Sat, 26 Dec 2026 10:54:45 +0300
Message-Id: <20261226075446.55545-2-kaynak.oguzhan0@gmail.com>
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

msi_test() triggers an interrupt on the peer and reads the peer's
irq<N>_occurrences once, right after. The trigger is a single
iowrite32() to a memory window, a posted write, and the interrupt it
causes is asynchronous. Nothing orders the read after the interrupt;
only the time read_file() takes to start cat hides this. When the
interrupt is later than that, the test fails with "MSI did not trigger
the interrupt on the remote side!" although the interrupt arrives.

Seen with a virtual NTB device in QEMU, in about 1 of 40 to 70 runs of
the script, more often on a busy host. In a separate loop of 96000
triggers, 175 interrupts came after the first read; none was lost. With
only the MSI part of the script, in guests running in parallel on
qemu-ntb [1], 9 of 300 runs failed without this change and 0 of 300 with
it.

Poll the count until it changes, up to 100 times with 10 ms between the
reads: about a second locally, longer when the reads go over ssh. An
interrupt that does not arrive in that time still fails the test, and so
does one that was already counted twice when the change is seen. A
second interrupt that comes after that read is not noticed.

Written with an AI coding assistant (Claude).

Fixes: 76ab785e7396 ("NTB: Add ntb_msi_test support to ntb_test")
Link: https://github.com/oguzhankynk/qemu-ntb/tree/v1.3.0 # [1]
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 tools/testing/selftests/ntb/ntb_test.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ntb/ntb_test.sh b/tools/testing/selftests/ntb/ntb_test.sh
index 020137b61407..321fe0603169 100755
--- a/tools/testing/selftests/ntb/ntb_test.sh
+++ b/tools/testing/selftests/ntb/ntb_test.sh
@@ -455,7 +455,14 @@ function msi_test()
 	for ((i = 0; i < $CNT; i++)); do
 		START=$(read_file $REM/../irq${i}_occurrences)
 		write_file $i $LOC/trigger
-		END=$(read_file $REM/../irq${i}_occurrences)
+
+		# The trigger is a posted write and the interrupt is
+		# asynchronous: poll for about a second (longer over ssh).
+		for ((j = 0; j < 100; j++)); do
+			END=$(read_file $REM/../irq${i}_occurrences)
+			[[ $END != $START ]] && break
+			sleep 0.01
+		done
 
 		if [[ $(($END - $START)) != 1 ]]; then
 			echo "MSI did not trigger the interrupt on the remote side!" >&2
-- 
2.34.1

