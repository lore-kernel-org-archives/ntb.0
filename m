Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541027;
	b=5fv7TR9gJGdn1SVLnre1VRPfAKfhkJjtxYmNeMO+QecO5Oqghh4tSHwqxD8S8u7+3JN5
	 Ab/qEqwiI0Gqvp8UMRracKtciIamawuvDtwyFGM/4JWjZCYlwifUKP9wsH0TvuH/I3hTL
	 UHajwSrUhpPqPkO+p6lzzCfzezlIQNn91WHfFFU+tSOOIDRU8AIfX3FFEkxVEpTIJQqX6
	 efMn+Ms0AnW+eSLdEl8PbUiOnL4gdtw/9ob/Pep6emxxVdc/38cfRar2a6Trg7RVsMowp
	 MurOjI/zBJro4Ig8Lh0zLay+3WBaSxjhR2U6kBueU0CdFnM2ITlrplauUXDZScLiI7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hPLQE/LSS5QDynvUNKCXWviQ8HVaZ4RuaTSPpPAKc0I=;
	b=mCvRzsRory3vUUZis5JOZ249hkoSjOWbmOBNFiXwzpVRiEPpai3pSOcDHn7JkXh9LVt+
	 F02JSchXjuxqtJPJzimXxHkA9SyXtV82WxZtmwdtgZ/t85SF8owjwGNd/fqLvq9jenBLo
	 Az9mefBTkcK+VALPMAosXZ6VEc/gDhuqx9Xq6YASJhF8UPNG7Dx8DxJlyZ7gODMBVzLol
	 5jlKQteuwnfEfF2ciOHwC6tMDzbmFq9CLJB0VjgsUOVGBkmbZLxVWDiUrOaB1OgU6AcnP
	 taeDdo6ECZieufNsNrxYYCvd7LRT74qEtWWJjbOS8UCDCbULC6jWnHeZ5xycbwjA1dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MG+tDRIl;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6837A606A31F
	for <ntb@lists.linux.dev>; Sun,  6 Dec 2026 07:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6837A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MG+tDRIl
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so14347675e9.2
        for <ntb@lists.linux.dev>; Sat, 05 Dec 2026 23:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541025; x=1797145825; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hPLQE/LSS5QDynvUNKCXWviQ8HVaZ4RuaTSPpPAKc0I=;
        b=MG+tDRIlO2s3WCDGNwuvgrWnvfAhnKQXi7RPHXpiCTgZ8L39cZpWl7kNLuekYXb0EZ
         E30gE54ArnYzqVxrp5eQHQbOjHKCO0ARggEK6QLWLBKaadYMMkEv1p7PVEI9pH1L+xxa
         ht7h0iWWYSIkENdGg0JK6EGDSjb2VrDQ3D25yAqTzIDv3cnaZZpWaGi6m4/u9SI7eWgJ
         4wE62rnlIeNLTBbaazHv8h2Ggb+i4frT728x3iUr10ITrimjTilyB35kLq3EfUQGJ09+
         mD1DHsxr5e795om+fg6SDiQJ+Pl3cOr/fi4g1HiG99/JgMUtpTZFsQPNaDuvfwQJ9xD2
         8yBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541025; x=1797145825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hPLQE/LSS5QDynvUNKCXWviQ8HVaZ4RuaTSPpPAKc0I=;
        b=nT+iBsaKEl2wUH8o29iNfat/B6uEmqMdh7Go/hu4PTdmaKgKCFNO4eOBCCOJKYbScx
         /tp/7wXMDx5fi3lQtnaVuk4P2uVu3jt7NjXklPjn/vG2TQv2DphQBHBSq5ZIDbWbtmF5
         A0cNRvikGuvE3FqFyRs9pkNrDoEedzQr2eEvuqlFHsIQqpxCzeCv3ZCy0+lTXT/eAJoC
         E3dF+jnEng1vTqDEOFguU+P8/A8vywCMaIKo0tzlk3xfUKjKIvB1G9y9VXhe2Tyibnb8
         jBr5auz+qe7keRD3VqGi+M79r0OkAY2830+vSOaoHZM0QM6vzHVGPX3tnDKP59N001Az
         aUfw==
X-Forwarded-Encrypted: i=1; AL+hErGEpTN76EooO2Ixs7TYJ4pPaF0imcC+s5Bh7LfPlRpDXiHMtxS9Sa0xfn37hC4E9kpoYfw=@lists.linux.dev
X-Gm-Message-State: APuU4Z99pwnu308Uyt/qR5HMxb0x1zJ3ki6VWNkn7+l4icGUg7tvoL+c
	7mi1ip4q3DUiPWQp5HCmG/PJea63GyWGZqeZdtx3olVUJtwixkgr/EQ0
X-Gm-Gg: AZFdTZcQf9a56XNp3BgjVmHwVBCtktOVN3JLthD0MJmxyxts/awigxaXfac70oDMIZj
	wb/64kUsH7Mc2j6B6EzODfwwe7hVvShO84988PSPDKWfLliJaqw0MQamVSloNWS3Ljfo/tNia0A
	U74XOvlJFph3HKQdt6+u2PIGDPA32OHJr9FFIFLQ3+ndY7iGp4ArIOIidN84fQdIFBTaKSdG9NZ
	qjha2NLDeqbI+e6HJuFZJXA3LmTVbpp2leZ484igE4KnvK+akfOTJvK5rsVCCLkKtXcX+z8DoNl
	d9JKc+QexpOIGHaSs4wXJmaT5GzxWRT6Stj+3pij1bAua3Mb2LILn252YCvSS5PQ04i8EjbZa2L
	SPYiTLU+0I5cyqQFZluBgGCOzyqvWXg+cM1XPVySziMUp7ERE2F0JDg3SB4OTSJsaAbloY35bQR
	TB7CqrADdNnK5fCe1lrMF4MQgnVVTqYNTvEaf+5Y2rrXvH2RtJuDLov82Ez+65BtMEXUewCxzvR
	CgHy9EvhdTGij0nQ+/Z0cSkp4AwBuvJzR2GkpvdIrvfGjBbW530FRQdayCh/PCpUf2OSWb1Fx9I
	xfdDu4fYVUjsO3/OMb7OP+uiwXpyP82z2IXf5rftUPmLKDXz2LCg+cvYqLoMVRFB+pRL2oA4O9R
	BCmKf7rR4zJkG5jVBU0go1e7L1g95MRriY+aYoiH9JOt3nrXK+0vzos5zPIQoKd7FbgWP1pZgWt
	u+XJ7aeVYkgCbI
X-Received: by 2002:a05:600c:354f:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbeb8cafc3mr143397755e9.12.1796541024597;
        Sat, 05 Dec 2026 23:10:24 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17160desm93147895e9.2.2026.12.05.23.10.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:24 -0800 (PST)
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
Subject: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late link cleanup
Date: Sun,  6 Dec 2026 10:09:56 +0300
Message-Id: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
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

ntb_transport can stay link-down after both sides have loaded it. The
event at probe time sees the link down and queues link_cleanup; the
peer's link-up queues link_work; if the cleanup runs after that, it
either cancels link_work, or tears the new link down, or clears the
scratchpads while the peer writes them. In each case nothing sets the
link up again until the next link event.

1/3 orders the two works: link_work does nothing while a link-down's
cleanup is pending, and the cleanup queues link_work when it is done.
2/3 retries link setup on a zero peer MW size instead of giving up.
3/3 keeps the scratchpads (except QP_LINKS) in a cleanup before the
first link-up, so it does not clear what the peer is already writing
for this link.

What this does not cover, and why it is an RFC: after the link has been
up, a cleanup still clears all scratchpads and can do so while the peer
rewrites them on a real bounce. The peer keeps retrying until it reads
ours, so with 1/3 and 2/3 it normally writes them again, but a clear
between its last write and its read would leave us with an incomplete
set; and a clear between the high and low halves of an MW size gives a
wrong non-zero size for windows of 4 GiB or more, which 2/3 does not
catch. I did not see either in testing. Also, 3/3 assumes the
scratchpads hold nothing from an earlier link at probe time, normally
true after our ntb_transport_free() or a device reset but not after a
crash or kexec. A clear at probe while the link is still down would
cover that, unless the peer can write them then. Closing all of this
seems to need a change to the handshake (a generation number, or
clearing on the link-down event itself); I would like to hear which
direction you prefer.

This applies on top of Koichiro Den's "[PATCH v4 00/15] NTB:
ntb_transport: Miscellaneous fixes" [1], which reworks the same
functions; the race is older than that series. Not for stable as is.

Tested on two KVM guests joined by an emulated NTB device (qemu-ntb
[2]), not on NTB hardware: guest A loads ntb_transport, guest B 0-30
ms later; the link must come up within 10 s. A test-only change [3]
delays the cleanup work by 200 ms to force the order; kprobe traces
(ktrace=1 in [3]) tell the rounds in which the cleanup ran after the
link-up event on A:

                     rounds   cleanup after   link came up in
                              link-up         those rounds
  v4 series              30   10              0
  + this series         100   100             100

With the v4 series the 10 window rounds were the only failures; with
this series all 100 rounds came up. Without the delay, with four
busy-loop processes on A while it loads, the link did not come up in 4
of 560 rounds with the v4 series and in 3 of 115 rounds without it
(short runs: without the v4 series the guests stop at the removal-time
bugs it fixes). With this series 200 such rounds all came up; such runs
hit the window only once or twice in 200 rounds, so the forced runs are
the real test. With this series the unbind-under-load test (use_dma=1)
and the load/unload test (use_dma=1 and 0) in [3] pass, 100 rounds
each.

AI (Claude) was used to write and run the tests and to write the
reports; I ran the tests and confirmed the results.

[1] https://lore.kernel.org/r/20261127020533.2481725-1-den@valinux.co.jp/
[2] https://github.com/oguzhankynk/qemu-ntb
[3] https://github.com/oguzhankynk/qemu-ntb/blob/ntb-transport-teardown/docs/transport-teardown.md

Oguzhan KAYNAK (3):
  NTB: ntb_transport: Run a pending link cleanup before the next link
    setup
  NTB: ntb_transport: Retry link setup on a zero peer MW size
  NTB: ntb_transport: Keep scratchpads in a cleanup before first link-up

 drivers/ntb/ntb_transport.c | 60 +++++++++++++++++++++++++++++++++----
 1 file changed, 54 insertions(+), 6 deletions(-)


base-commit: 0aa2e6bc39f17e1199345aaf21278e3ea25e6036
prerequisite-patch-id: b954941a7a66ae77636ddc401305db31689138c9
prerequisite-patch-id: e6ed5be0fbead6a3c00bbc42153eabcaf42d11fb
prerequisite-patch-id: 3f510b83fbf9240c64ea6115de25ac8ef8642529
prerequisite-patch-id: 8a4e919a25055c8f3bbed01def07b5bfbbcc25fb
prerequisite-patch-id: 4145d6956e9f03f3c425f093b68f6b617290302b
prerequisite-patch-id: a83d11a915d2edd5ee5ffb82f7656cda47161545
prerequisite-patch-id: 06ff83ea4246b902816f01268849e6f5edc7cf64
prerequisite-patch-id: 1add4889fcfc25e4e111c0103ca947ad301e2e4c
prerequisite-patch-id: cdfac2a4b47b92c9b5c454dbd047577284190c94
prerequisite-patch-id: 1bafe7eb5b5db9a3fe355162d6ac30d3cc77507e
prerequisite-patch-id: 050f5390a0004e80e56187512162195e657dda36
prerequisite-patch-id: 369b25058434db698967792ac21df54d0f6a4dd3
prerequisite-patch-id: 91c68f035371cd778436877a73afba71e07ae881
prerequisite-patch-id: 8e043b113b4d5538a30c4df4babc1d70ba227474
prerequisite-patch-id: bd22304fa63b345a852032f369fa98bc19e7b2ab
-- 
2.34.1

