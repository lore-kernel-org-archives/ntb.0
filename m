Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838784;
	b=cu45CDczTl5ZcqHNgTu/qFL8SFxP0pKylI7wrCONCUCPMcZm0xJYbpSYi49+gzwVu9XF
	 i/i813w8iMON2BnzsM7qYbOIYQGN26SDk/xbpzKGDGd/3UQQZCCrd+P0WJqbORrcmCbLw
	 TIWO5PsTAd886i4J/pmMNA4JtBMZy8TtX7HsFUhQtD7O9O3VAIOHVMZGNdkOOYPq9x2XU
	 MNlOPGysrKTDIug08pAxFBIE/aV8fGOFU/pN8cMp25TQOcJO+xSSUGIalOo3ddmtp9S8/
	 bbzsxe2bTupmWufiTFqXusbs9zbe2kqbE0Vj+2jq05LvlmzhSbiIK4IExX1bg4w9knw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NG0GRJ+XYfTvGww8Ov3Nt3IEN93JkwGM98/RQfQl/vs=;
	b=OKuvs0EE38Pzi6+Ub6waR4IQCR0dzPTjCkkip9EP16Ic8c+VZFMxE1tUzm+1slUgksB8
	 ClpCFLi6wn9nu8WFd/I9o/Z9g/g+vIiS/EWvat7eKQNDhlwGT3lgcgg3HDEuzLNEnQumO
	 1tpHtPvSQjnBJ9OC1AZJWmE5qDqTriaogjBz2zcb7hGJ1o6dpNlX0+Jp3fAVQ/J+0OVRB
	 wSx0oo5j8uPTCAtMfUzHmd54oR7LaeBKwdQD1f1o6odoCrVMk1/kLHjW+vbIucW5hPM7x
	 ittpWyHQ+Wi6ZYJ1oCbN/nGFkPt/AqRKhCAkIcvPD8X+jFTljD6IIkTwXQ0bVdC7cmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMMbEzzT;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8517E606A31A
	for <ntb@lists.linux.dev>; Wed,  9 Dec 2026 17:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8517E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMMbEzzT
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso8082395e9.0
        for <ntb@lists.linux.dev>; Wed, 09 Dec 2026 09:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838783; x=1797443583; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NG0GRJ+XYfTvGww8Ov3Nt3IEN93JkwGM98/RQfQl/vs=;
        b=fMMbEzzTPoLimkcA2xsKgv85qE4dwnnFU3h0GAOywbemZ0kKuSJYX5ezI0f7YMi7Ly
         1V9todUuU8eNI7PpPLLXrbJwOqNReEwdIRRoQt6Zjs2qXxl3E/QS7Pi+sKeuTwMR1QZW
         murICfj4s5hHjnqmAT6sHKsUWFsU6fCUfdZIQISd7hthiTLd9gaZf84avn+rNmLo3Oxc
         WH+pzyE7HNV2xTP4JH53EpTqBTJXiVc8z7SF5eempd1nni4wjsZuDHVx28voseGm7ar6
         lQ1VYniR7PirQRzImEIGa8+Mxx5AXwfv5nRKb9ernfgkoB3OHp4wXOFEw4XpIUz2B45s
         KDvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838783; x=1797443583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NG0GRJ+XYfTvGww8Ov3Nt3IEN93JkwGM98/RQfQl/vs=;
        b=dB/dOiaV/XFz3i+t35p3tErgmTULVW4rtHAVYWZUTfQL7qyz5I6EyB+T7PzS61fthF
         6w/INEwWVG+RhKiGN9Py7PlXHfnFPe2Jgh5yIHBDdOEGQPcl0oufMg7+yM5mOUyEe/4/
         8kQaGxphffYCIyJ9mNajeiG8i2UNwRR5Qi9gxwy6WLIsokKt2qSnnjEyxI5fuUlZ8iuq
         zCqHCQTMGHWBLwdhRER5DrIWHliZ/ID+G0m8p2npj0N5YfdcToejbw/yiVrUZsQrfS2Q
         r3iMsHHLGKzRiNlvT+Gody3a4KVNzRKWkT/F07+HPyH+g9UrOo8f8Fa3VLFtRglh/v60
         vuzA==
X-Forwarded-Encrypted: i=1; AL+hErEghSZYGo+5k5pSc1C+r6NpNQPxVSvmO2nNmWnqQBjWPb9Be3Y0va3T/iMVC0oNjJPm5h4=@lists.linux.dev
X-Gm-Message-State: APuU4Z8x/b+0LZp7yPtHBNdCzHEpif+jbs3T8wqhr/iAhLmtpdiHYRFD
	jXQ8lC122kX5D5db0NfTp0EexvlqTpJob1Rr36bWoH2Y6pUOuHrWrvyz
X-Gm-Gg: AZFdTZfTVWiXestrZxl8yrihRqdA1a8ADJ2/gtM54CBm0P4rnqwbbMaH6MfQ2GsZfba
	9zVdNAaYINLF40hymfr2KqocfCKDriiSTol+W+Elqe0Tu8lI2JeJ1vciv0RM4wXZzt4D/twVnur
	cAFJ1DgG2j2oBIKzixrnB7poW6a4UGitmoTfGYzg+WUgHcMElhypMzxObVdg4pwi3Dqe7bf54SB
	6h+9XOIzLt/e/p0oVcdJAhPzW9nCfnAwx1CDziqP5K9G5NSrhUVAKyKpKLFNFioMxv690Hlbc5+
	7WmA/lOk6MBRmy65vtar+0mq1EZTK5vmpPN1rP1og5z8yElZGgTcPpkT8NaE196J4a/LHCj+vB+
	GBSe8lqCXCnBem7wL/+JptkxBi3LveOAaB6tPu+7MIj9TunJA+qRxH8LJC69LMQ0PBF0h00y4b0
	xp45yrPq1NeiA46DRe75PC6ZQmHuGkljLHtxBeHmLuTw0ZIpmjaZFnud6ia4S6cS1QYwRHXLyT1
	UHPrGL39EaPsrHRpHhnz7/xesXGMrfrrzz7Cm87U8X2spsdg9/OQJqGC1TZRQqwukXuGctaWqMP
	o3Vue4jNOo4N3x95/pYDQszPf5DQtbVL9ThFuI3HCNFRR1Ydz09/3WSS/L/OVJ5Ue5sWkpRBN49
	PpW1lFaN10PTBgRlXmstFs03+ZsXYaKEDBYMuhWTtoN/LNSxyRtYmY9khTT2l0hNGJnyrEz3kj5
	HDoKvtd1OnYUhs
X-Received: by 2002:a05:600c:630f:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bc0ed4822cmr64234915e9.27.1796838782811;
        Wed, 09 Dec 2026 09:53:02 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19ff5277sm3496775e9.15.2026.12.09.09.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:53:02 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Jon Mason <jdmason@kudzu.us>,
	Allen Hubbe <allenbh@gmail.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late link cleanup
Date: Wed,  9 Dec 2026 20:52:53 +0300
Message-Id: <20261209175253.12896-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <568ddfeb-b22d-45ae-a9df-85ffd68ac44c@intel.com>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com> <axa_BkalxhmrR1nb@z790sl> <41bfe971-aed9-4147-be1d-22c33b8c9f82@intel.com> <aximxIOHIYGYMAWw@z790sl> <568ddfeb-b22d-45ae-a9df-85ffd68ac44c@intel.com>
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

On 12/9/26 8:25 AM, Dave Jiang wrote:
> Oguzhan, if you agree with this direction, feel free to take the
> concept or patches and continue with it to upstream. Thanks!

Thanks Dave and Koichiro for your valuable comments and guidance. One
link work with the VERSION read-back looks right to me. Please consider
my RFC withdrawn; I'll work on this.

I'll test the POC on qemu-ntb on top of v4, including one end running v4
without the POC, and if that looks good, post it on top of Koichiro's v4
unless he would rather fold it into a v5. I don't have NTB hardware, so
tests of the read-back on real devices would help a lot.

Koichiro, separately I have a fix for a use-after-free of the MW buffer
through qp->remote_rx_info. It points into that buffer, and
ntb_transport_tx_free_entry() reads it without a lock from ntb_netdev's
xmit, TX completion and tx_timer. When the link drops without a QP
link-down message, the link-down cleanup frees the MW in ntb_free_mw()
while one of those can still be reading it. 13/15 clears the pointer,
but a reader that loaded it just before can still read the buffer
after it is freed. The fix goes on top of your 12/15 and 13/15. Would
you like to take it into a v5, or should I post it on its own on top of
v4?

Thanks,
Oguzhan
