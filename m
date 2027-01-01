Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844043;
	b=B5CVIZFSPLG7xaJTnu6QxwBUdsndGyELez0lvlh9OXY17tTRt1q+ccT6kn9YhT++L7Ct
	 6lWanNSNrly1x3lEU6H/3+am4BptcCNx8NSbXG/bvVo2I6cAWigFHZYOyt+bljjDpaapQ
	 YrY1aOGXmJ/cDtEbSnf6MFicanzBBEmq7ZWia2fZv/vdaBumsmyDVt2zFcHy/LGCH6ttr
	 WiRxp7lXwbvAp0ev3WgpyWz8Y6LHTuH6JyUrSCy88i1ItLoc2JGnSTlFxJgi9CkxjGmSY
	 brCS9Nuj+1kQH8ZPXxkAIWDjBUlKYhSql0ZNTFiwqyVanSXbDMROSexH1cVezBNryxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=1IV80BO4okH+oKZ+fR3DkPfAaoNu1EWGhI/oZBhg844=;
	b=bOuRFTzNqLWbujdAlTxG+o+UcDGz8TawV2inePJTPmA/RKPEWwyVbZQj+9Aauol4HR7i
	 OrA9J6zk1GAXVo1gdWXWgiOZpAxLdBg5xvKlXs8ds6gPPxgFrVtbwYb5WgIGrEp5v2r+c
	 2Mo/J3cp7WiYbi4Tgik1+Zxa0gD+46PefPsINubj7kx6zeEvdDDdZH5WkGi4J75+1br2Z
	 JDMX5S0dWUHQK3Mmvbm39Q4+WKo6maiJUBUgCUlkizHvATMBQmotnd++hYMEdovMWWVnK
	 Nq/hCd5h218i/6b+bQFAg05aZD7irJPHkfFFGVUN1vlqYIX/fuygCChsC/UU7i3I86g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kudzu.us;
	spf=pass smtp.mailfrom=kudzu.us;
	dkim=pass header.d=kudzu.us header.i=@kudzu.us header.a=rsa-sha256 header.s=google header.b=iE415tNT;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E079E606A683
	for <ntb@lists.linux.dev>; Fri,  1 Jan 2027 22:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E079E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kudzu.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kudzu.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kudzu.us header.i=@kudzu.us header.a=rsa-sha256 header.s=google header.b=iE415tNT
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-560a9616537so73660011cf.3
        for <ntb@lists.linux.dev>; Fri, 01 Jan 2027 14:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1798844042; x=1799448842; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1IV80BO4okH+oKZ+fR3DkPfAaoNu1EWGhI/oZBhg844=;
        b=iE415tNTOKTvzswyyQ0Uy403psh80VwzGfqFL59Khf/hqdUk9zzJPVrDLmV6O1wyru
         +3IVwZsm4bGJROFHPGK+T9QQFUnKozvCMRg2hNCMTsgDCEGYMCXMHHJ49wk1UYd+tYgn
         xSfHaX5wNkph7U7XsVlYf0cD/psuqw08aiQGoDCjMYnBG2V0mJ1p93SwHsfZ7Xn4zNXL
         R6hY2eCPbcrtWcIcQ2Ojgi++7ywqxPTQOdDkcbMppHUKBNicOAtSu+YFLRFmaV4dxgU2
         q/raCgDPGLJMyhsNpBLbFZHAINr/gzHEFp30apHfb+C1mhg+dscVVxSqf1Akiq8KH5BN
         ZkHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844042; x=1799448842;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1IV80BO4okH+oKZ+fR3DkPfAaoNu1EWGhI/oZBhg844=;
        b=gwb8W1ouPOrj5NKebtO+uS8oiy7SH5vVu5hjlfVY3qr0emivfkXE/e7UEhN+oNzr/5
         8oM3mFquDnTFkVPMneYUanhuGZ+aQUOWn5o7Fc3fZFCAPJegL8dgHXZEiiZ2raDqMP/b
         jjXavrLinK56UomsmoNVbNB7y85Nj4lPfQaqn7URDsXUbA8m1tyRrv5gPK8Y6E2NoHQz
         FNC7AjKthIzHpXz2nf6R7YksvcfF0oUPwbk90fZbOFwbBAqwPyFdfy2PIhrNbkkcZwlN
         fbovZ3lrEcGkpcTh5NtXhkXBjcPJn7+ICMpB7QnhBXpKHYlpyexqtcPqPd94M4nzNB4Z
         8P7A==
X-Forwarded-Encrypted: i=1; AL+hErFOxcbmED1OJ8ZzjjAqT/F3y38x8af2MLUWVLwkNCOkk83ORVjASdnNoTEQMFW3Eu1KwjI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFCjk0ZOcKExDDxPLaCyum03lCmQfmeI2eySivUCJHCm+GVDdVP
	phooXP4UMwYFz06CKp9g9CV/dW5cldZGSsN0LxBt0N+Ye8W4Ei8xq5JqPtVdBb3Maw==
X-Gm-Gg: AZFdTZe2AB4SXVLWtlSGXowYD/llEF1qA98xyjxZ46FnxetbEVdRfBrVSH0MrzV/KlP
	i6mAtbbBZ4RVbeHNa0H9JZ77pMOyH7O9VUvqOQSHcp+xT+TMCh0RTK8lGex4821BdiWlw1geBFK
	edT4JPQf+dluV2oTuFV5qImvpoMsn5xmfKVP/84NsqUvVgC0cpUeSj+r3dx394SrOp/5ykkY5uC
	xV8xUd1SjGm1TUzJaxIS4XFGh2TS7DjTcFOXiLnN0dCRzGJFjYiw0x8SuggLi4p9H7OZ7cMWeDY
	xOUvjQOI9tpc0DTDYaOt4T5+t2r2NNmtSGoGYe9nG/90XucKVuWwWcMiZbo3mRAy5dc7YX+E5Lv
	c8pUXyaeqqXPiuR/ewjTKEhkc42Lu9qMkqFS+VypdvDAUbXAIg8oB2D+xNRdz/YUyU3pmdqMLwy
	u3B4F2gLi8WrW/gVmJ13JguDdZMcyaRW3+QIAp70J7/cXqHJt8Yu8ixOc/8ejQA9lSFcwAXcjuZ
	Cpo/IziXCvJ91RwQxcf15YDv0s442vmpJ+nc3qHi+2ZDCfi5Ag7d1LZglEh4EqTCTa9FDsq7v1T
	Ei1HEgVeqiWRgzZoiD5qpUQ82uD1jsIcs40Izwzs
X-Received: by 2002:ac8:5756:0:b0:55d:2e60:886c with SMTP id d75a77b69052e-5608f458d31mr558690951cf.16.1798844041703;
        Fri, 01 Jan 2027 14:54:01 -0800 (PST)
Received: from localhost ([136.56.27.188])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560971e9d30sm238389331cf.16.2027.01.01.14.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:54:01 -0800 (PST)
From: Jon Mason <jdmason@kudzu.us>
X-Google-Original-From: Jon Mason <jdm@athena.kudzu.us>
Date: Fri, 1 Jan 2027 17:54:00 -0500
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org, ntb@lists.linux.dev
Subject: [GIT PULL] NTB bug fixes for 7.5
Message-ID: <azguiP1HLrtJvPri@athena.kudzu.us>
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello Linus,

Please consider pulling this tag for v7.5. It is all bug fixes, mostly
Koichiro's series closing races, use-after-frees and a deadlock in
ntb_transport link setup, cleanup and removal. The rest are smaller fixes
to the EPF driver, the MSI library and the NTB test modules. All of the
patches are in linux-next.

Also, my email should no longer be flagged as spam. Please let me know if
this one was.

Thanks,
Jon


The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://github.com/jonmason/ntb tags/ntb-7.5

for you to fetch changes up to ecdd9b5c6ac7c4d7a36b577c64ca48d3850b3a38:

  ntb: ntb_tool: accept hexadecimal addresses in peer_mw_trans again (2026-12-28 15:14:50 +0000)

----------------------------------------------------------------
NTB bug fixes for ntb_transport link setup, link cleanup and device
removal, addressing several use-after-frees, races and a deadlock.
Also, fix MW command handling in the EPF driver, error cleanup in the
MSI library, and a use-after-free on remove in both ntb_tool and
ntb_msi_test. Finally, restore hexadecimal address parsing in
ntb_tool, which had broken the NTB selftest.

----------------------------------------------------------------
Avi Weiss (2):
      NTB: epf: serialize memory window parameter writes
      NTB: epf: propagate MW command errors while status is reliable

Fan Wu (1):
      NTB: ntb_msi_test: Cancel setup work on remove

Koichiro Den (15):
      NTB: ntb_transport: Remove the device debugfs directory
      NTB: ntb_transport: Start TX offload thread after queue setup
      NTB: ntb_transport: Make link setup flags atomic
      NTB: ntb_transport: Avoid deadlock when cancelling link work
      NTB: ntb_transport: Publish link state after QP setup
      NTB: ntb_transport: Avoid losing QP link-up requests
      NTB: ntb_transport: Clear link state before QP cleanup
      NTB: ntb_transport: Stop QP work before freeing a queue
      NTB: ntb_transport: Stop RX tasklet scheduling before freeing a queue
      NTB: ntb_transport: Drain RX tasklets during link cleanup
      NTB: ntb_transport: Wait for RX completions before resetting a QP
      NTB: ntb_transport: Prepare remote RX info accesses for MW teardown
      NTB: ntb_transport: Clear QP pointers when freeing an MW
      NTB: ntb_transport: Abort link setup on QP MW allocation failure
      NTB: ntb_transport: Remove clients before freeing transport resources

Oguzhan KAYNAK (2):
      ntb: ntb_tool: fix use-after-free of memory window debugfs files on remove
      ntb: ntb_tool: accept hexadecimal addresses in peer_mw_trans again

zhang jiao (1):
      NTB/msi: fix error cleanup mw index in ntb_msi_setup_mws()

 drivers/ntb/hw/epf/ntb_hw_epf.c |  37 ++++--
 drivers/ntb/msi.c               |   2 +-
 drivers/ntb/ntb_transport.c     | 245 +++++++++++++++++++++++++++-------------
 drivers/ntb/test/ntb_msi_test.c |   4 +-
 drivers/ntb/test/ntb_tool.c     |  35 +++++-
 5 files changed, 233 insertions(+), 90 deletions(-)
