Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541063;
	b=xI+Gr11xAFnNm6IWAihtXfXQEhrKxGb/Km7MsiQugIRLtAhWi0llUiiA79T56PCKQIyX
	 tHhtleUXodAwo34kulNxYs5sQ5XgU4hWaAj0LDRIdA6O/GnaXIFIRzHH93qQsge/C2k5O
	 ryfCuBrZE4G8IhvKo8x/LWSfn8Wn/BonwfwuHFtGs7QpBIoU7NMyLmUY2BqUsJn7aF3uO
	 jtD6B+/0ZC/Tlp75BjDXMkSm4/gHP+A6Qe4UstdpDpUcJ72RkFhnMNvsy42eEUmI1WwoA
	 96YgZqJ2QwmLJ3e0+zT5sYZ8zG37yV/W3HVAtLF02kkJFb+1PPVRWIMNJ27IGGlyzaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QoTAK0L4uQ0xvNbKkUH9EXskDTWVSvnUpg92OjNCHPk=;
	b=s25+ddQCczMCkPdgnB5mKxeXaaq5y0/cw66IPaz6MWrxOD6XK7Dt6sPPpAt3B6VKz3cg
	 +UlzObfsw0knl3CTvfrLOD/stB6sbZgaMaW2y41j+U3me1JvwcsT48v+5t7TiDtUGxSTH
	 cRAu2ieKKpaNp1cryilM8bo/pptPUbpmRZPnLmtjuMOcGB6D/DYbI5poNNliWR/5UURgH
	 SeSEY3Osfpg7tfVUys60OuxifUzUPcgyc5SMTnhzsVqt0H08sNaydDXS/IPaTfxld0bv1
	 M47TRORdjanvLX6NuHf8SvPGQre0MlO4g+oQkzujzOa2Iv6cZ1Y5y+IEFgwWtI6p9og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghv4Rh6V;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9090A606A330
	for <ntb@lists.linux.dev>; Sun,  6 Dec 2026 07:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9090A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghv4Rh6V
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so19351135e9.2
        for <ntb@lists.linux.dev>; Sat, 05 Dec 2026 23:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541062; x=1797145862; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QoTAK0L4uQ0xvNbKkUH9EXskDTWVSvnUpg92OjNCHPk=;
        b=ghv4Rh6V73CBQQ01Hxcra0geQ7YE1EgqTmLgh8dmPg665tDr/soTs1pSRWMEaXKwv4
         DX/sJAa0udrKfOUeRMdHtI1gFc3ZN1AXuP4SlqkJZjM89zX04n6ddeNujgaf34T5kzU9
         iJ2k5fITzha5ayN5HXD7a9dteXlBbdMBVJrkV0cWepgikLV1iTe6F5LfCzd/YNK1hc4K
         AECBWcabTivJZ3L4SQobWupBXpbG0oY63wqvsgq3Q2E1iacYmEeCgySi7aAwkXPQUt2L
         eLRtjDykvu8XSix8GSyVsAORARr4vKdgSFLTcgbzN1/RiX9hctCRQOmnuB4rCnJyHVbc
         uwUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541062; x=1797145862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QoTAK0L4uQ0xvNbKkUH9EXskDTWVSvnUpg92OjNCHPk=;
        b=eqgC4nc0t4WV1cFm4wQeZ7zDaD39dLMf5Z15Ys1F5EDjPNL5gFDJvcf5+3imxxlMCW
         0+RxcCyJuiC029W5I/iG4tXOm7TafBASYDXKsmn4owFJomE2TIpdju3+TbDTdouNmQN8
         L+XEiDSY+IsYSkHeCYhoNgNabw0dyq2p5lEHgVxvEWTb/tYSAjCPx6rr03Y/af+hxV6w
         vgPcYFx4OO7U1jaErtKBp02Dvje4eDQphgux9hXSEkmEV9HgHnD+IouiWywS3rQiEDJ7
         K48Uz6+pcnaYV3L+cys7YVLVRQKOXo0wbFK7J3BPjdRm6pKJ+lgiS38CCi7R5NeQXIpE
         iF3Q==
X-Forwarded-Encrypted: i=1; AL+hErEceUo9+oltQJ8Qxphig7pd5u0MFvZzAa+ynTVdU8/mxSLJ+SM6vMdcLbcROJMoIngW6+M=@lists.linux.dev
X-Gm-Message-State: APuU4Z+EI9FDS0IN+x1B6kingtCN8rSRhkIpa9RprE7AgT/dPJPLGpgH
	pt27yen0PDtc/14PeG+s31XXWGm7xKyFCQvJiQFBLouB9u9+VvTKOtXE
X-Gm-Gg: AZFdTZfvFo9wRamPCrOzEOgFWSWZerQtqdt3nbqoKCOiqXIypCbboKQ+BOtif/nqKhD
	b5jORdFT+D00/IMq6fsDFD5AJU2j9cY0dTvVlZvQVhlS368T2R5z7mJa1fZQFiGnlVmS40n7OAR
	34m5kkaQBir36+Hcyoscr21dLch/E4woSZT2CwOKeC4KO41EduOBGV5dgzH+C5LRdcKiCMIVA/E
	tLmSm7mYcebQElrnyohET/VpTTbvKWgiLMHWbi/zyqiW27/2xaMlV90IsaYUaNsVTklIJceaKXN
	nNOqNB/LGPzlEv4wtJk8i4s19DNW1lt2rQwQBcBs9y1GDBe9OBzDQLjARv8IP2eg1b4EvOJ2jRU
	N7+R8kO+7RRZ1NBrB9uVVO8I9RpCGUd6IOzotRbuaWcqtufVZFsRcBC0zsvqN9rPHqQQ/zKkEnF
	Enra0esamlGJwZiBCMtiQvCFw+DToZfjUuABRQAMPCaKUlWfumlfXen39CevJCWo3rYfZySvMbQ
	i3UnDc/w9SBIehKa7erqJcKZ9fmBM0QBR2pEWYBLO3AhnFFxUawo+MHGhDUC9bEJhsVoNs1y54N
	cMwyJcf+83v14eIS9XcFStwcgdcb+SpN1bFKea+qGdsP/Try03fvnJU87r28OyxIJwRKoewOUAZ
	m43z6mLo4Zk1S1W9b/TpIPQeI2JvMsAEmCqcXy3EQTKtDEnfyVw9IENdNsYcyHZKVUGxF/YXkOa
	LH2i9Hx7fHiLHi
X-Received: by 2002:a05:600c:a4e:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bbeb879e53mr132530355e9.14.1796541061979;
        Sat, 05 Dec 2026 23:11:01 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17160desm93147895e9.2.2026.12.05.23.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:11:01 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Subject: [RFC PATCH 2/3] NTB: ntb_transport: Retry link setup on a zero peer MW size
Date: Sun,  6 Dec 2026 10:09:58 +0300
Message-Id: <20261206070959.8519-3-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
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

ntb_transport_link_work() reads the peer's memory window sizes from the
scratchpads and passes them to ntb_set_mw(), which returns -EINVAL for a
zero size. link_work then frees the MWs and stops retrying, as it does
for an allocation failure, so the link never comes up.

The peer writes VERSION last, but a link cleanup on our side clears all
our scratchpads, and when that lands while the peer is writing them,
VERSION can be set while a size is still zero. That is not a failure:
retry the link setup, the peer writes the scratchpads again on its next
try.

Seen with a test-only delay of the cleanup work on two KVM guests joined
by an emulated NTB device (qemu-ntb), with only the previous patch
applied: a trace showed VERSION read as set and the MW0 size as zero,
after which link_work gave up. The next patch avoids the clear before
the first link-up, but a cleanup after it still clears everything.
A peer that reports a zero size for good now keeps link_work retrying
instead of stopping it.

Written with an AI coding assistant (Claude); not tested on NTB hardware.

Fixes: 84f766855f61 ("ntb: stop link work when we do not have memory")
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 31c214d14..478f2f6a3 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -1172,6 +1172,14 @@ static void ntb_transport_link_work(struct work_struct *work)
 
 		dev_dbg(&pdev->dev, "Remote MW%d size = %#llx\n", i, val64);
 
+		/*
+		 * A zero size is not a failure: a link cleanup on our side
+		 * cleared the scratchpads while the peer was writing them.
+		 * Retry; the peer writes them again on its next try.
+		 */
+		if (!val64)
+			goto out;
+
 		rc = ntb_set_mw(nt, i, val64);
 		if (rc)
 			goto out1;
-- 
2.34.1

