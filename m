Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054570;
	b=fHicuejhqVw+1Qyfp9q0s2NBh6fY14xfJ0RqZBu10Ib1DlT5uW0Fe/0TrwiT8iywP3iI
	 xfaK2JPx72DkeXcIm1npJghNRZiXPFb32cQVDKEi6a7kiljMQFVsqe3n7Iu2vUkbVnm/t
	 Ng8VoROrF5g0T3up031WOlJ73P08+BttW4RDGG+pZ83ANbbRRSHXZciuNTiAzFZLrkSy4
	 RROkeRWBLUF0midOXpdP/aDSf6WkwwXy9gVtDNliH++wgrUBqtgLzFwAQ2BgJCP/byy55
	 gGLBvfASM734INeMDuuPb/YsQZlyy+uQLUBaztNZ/F3lKm3K/r2gPCexFjTY4VM/93Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
	b=WYrTiUkiTVTujf8ubWJNZaf+mI32ikpGCT82Fgp5ccav7ZBolUmxAz3QJbGpwaNesWBF
	 UpH2NNl4Z6Hu2cGs2FwCu9vc8FdYdtwSHJjR1X7O6huJukb8ObAHswJr2B6D7Zb8QZWWo
	 KiFl9ZxwmPAL1EhevIo0vCCVbFHjoLSNng35dPIOYgoedBbp1GM6CjfIqmFx+316qDBpT
	 q8VfWM/nzOlMCh8SwUoKUYVJgewdcqGTnyTI/ZaL144hWU0gQLMC8X6EGvmGI8M4sdmtc
	 Mkzq0ofsBiAdFkS3fklc9Lj4aQo8X83gyFAz6nS5/iLYIDPgSeUMv0ek47xWMfZnuBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=beNtFlp5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA15606A320
	for <ntb@lists.linux.dev>; Mon, 30 Nov 2026 16:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA15606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=beNtFlp5
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9214032a2fdso90354096d6.0
        for <ntb@lists.linux.dev>; Mon, 30 Nov 2026 08:02:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054569; cv=none;
        d=google.com; s=arc-20260327;
        b=Vxq7LcCmsjnTrHI7XsTqEbdhkUPPjdRm+JQaIUFIopKGokE3ht2QRc/lPtRmBkC82N
         G3mpd2vqiGFkLJg5ehT+s7CfwDSYHysJN10AGn80idN+ChBN2PKpAeE1qo5X9mIlIuw8
         azSIFSBWPnkUhHyz+qfBIp1DMcdfqGepcdyqUZBrgfyW+9ErlJMhUcD2XLoVZT8BFRlC
         d/yf7zq4vTdWTWBLua/7sBaFTtEew11/c8IY+dPtT4/Li4vQQoLBprUc0lEEMYsfqO7/
         jGECn/qE+DPt35sEUUaU/8xxqmzYn1b4Sbq7RAvvRv1EoNgqTtdyOfhijwqxYOe0yEgd
         FTVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        fh=xUzTLR5fFp0uxRFG8MU3OyQcRSvDMhnzS8M8jDCyXyc=;
        b=fKERvVrQjD6QsmIfUhLXkKZB7p+Z9uVgsw1SJwv0E2fxRA53mK1FG9cQZc22cXwsHB
         xSR3RfvMA6lbnYWcdaDURsSkRU+rwonbZ8f42/xYZHUcxptRHg+Z9TNOLsTdrQlEDA0s
         ff0sk4Pc/kzY0wzRuyvhukXJ+vFIqc2jPSx8Il6n+5ycptZBT73zgsZ6fhz++gK4uU/p
         +Cg0KLvCnqdGVGU62cvbcMJoTjeEIZwROJR9Omwd5jKAOiQ6ZuGqZbH25slVL09pSLIX
         n1DsqJGT44m7esVfCTogyub4FUh8JUffPooD4aAIrPEM064HH4V/PKUMHwlp9atiEzjb
         1AuQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054569; x=1796659369; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        b=beNtFlp5og0IESmAjMcrmYQgvdol4xmHPSA1aGWhnF0qdSPaCJmUjTW4AkCHQDi0ig
         +xOz3jYwhIjEpHkm2PdPf6pSFGm8i95VxpeYwYXw+icPXLPS7ff9P37PAS7MooXYHHBM
         vDobrN8Y35FvgclPMBip/zVWlIZBE3kWJlN/3OpXBbptFlmiHdCmvxVwdTCbWmSc69Le
         0Fl9WxJaSCxlycZU2HBHvkTj1ZJG8eVJaY7Aw3Bqufa5yQ081JfYEXOw0eZc94Cwrsyi
         xezdEHEGh/3fAuL2h1Jf9R8b9f6HfYE+RlL4evAccbmU+QNYKY1C3+QQ17wNDv3JSY3y
         a0+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054569; x=1796659369;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        b=J9xP/1RHRA1rz+yJJ0GPD491uLdWzvss3coQWoic0iy307KIG6YUK+kzP234vA8cd/
         P55HpvvWXvl5W1mmE39D2T2vCF7Bxx1iDrOHcrrH61h74OKEw+HJ2ecmy2VDKNCs03eR
         uMkb9odO23sQeLG8iQz/OHLUy7sXxabTV22/iJUB53TTujx5cXVgRuxYyi3IixcZBSgM
         4oLG7hBtquK294zpzwc01nfasu9uI19YPSgigIKZ1mzHg9H084DsWI8y/FzaKijB+Y15
         xxvYKjFVVK7XLwS3P/1g+HZ2uFMGKlwyiWhlRskUf6fIQp7vZ6jJvBYcKujWmX26OJqm
         c/9A==
X-Forwarded-Encrypted: i=1; AL+hErE3qblcbeJML1mV2OgIPUkE8d0tP8oSzdbm03Gjkx8//gOiYaZUNNNBv5o2Xqrgwpdqe44=@lists.linux.dev
X-Gm-Message-State: APuU4Z/7IDz2b0G3Su8IFoPjFYZoJRB9jiwpke4qhF5D2i2/rOH6J5sr
	n9/EVdfeNjVs9Lc94sctIxp+t1ellbnFcOwm31jWLizqtj6wf1gz5+XN6vSKXxQz6wD46Bsr/+3
	pRr4s4gN2uXcqS6ysyIWKuR499UiNqiI=
X-Gm-Gg: AZFdTZdrJjIWn7c3/SuCWvHkXrK+WOHHqNKdxMaWuDbhfe1oKPV1pa8ZtGSlhPVSnwd
	5h0b59p9i+W4LXi646WPkMc4xPwHYhddsRPSfOZvn62vwdPNrEHruTHT9SIUW+e07Y/LAwR59pe
	WZ8dj+xyxfvHNNrVf8AF0zqqpF9PjU2jh/3jpX5dbb1c7eZP1TEYHsoXiK87dI1Idb7vZ0nI77E
	ohmWbIkyRwI5hHsPJBQKIJwi9C1TpUJ9JPaoOF/+dFFqtn2I0BOr4wY4HdpYqbyVsPxtLkG/hOa
	6WabB0fqQseCsbRpusSpeMKNLEns+LSNJ78B4Y6/rizJItJySUUF0Q7QoDe9gOxpkuOBO2WjxPH
	KEPKV3nHv1HEclcGw61NOnVIEXj9A1A0lEQ+9JqSasWhrDXTmtYpCBdKl2rNnr1zltpr0sh+rIe
	KjYUjCpkXWRYZbyIA6L0/Dx4T4NBorN4vkse3gdB5uLaS93ubxg4HDkSGv6xPVuJIblRck/FqZY
	U485RdjTH91W4AKmyz0Go9ul9b+rrqfVA==
X-Received: by 2002:a05:6214:1d01:b0:91e:f8bb:bfff with SMTP id
 6a1803df08f44-92134a695bemr652232136d6.10.1796054568687; Mon, 30 Nov 2026
 08:02:48 -0800 (PST)
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127154157.3541-1-kaynak.oguzhan0@gmail.com> <aw1hCuLuy095Js8m@z790sl>
In-Reply-To: <aw1hCuLuy095Js8m@z790sl>
From: =?UTF-8?Q?O=C4=9Fuzhan_Kaynak?= <kaynak.oguzhan0@gmail.com>
Date: Mon, 30 Nov 2026 19:02:37 +0300
X-Gm-Features: Aa3M54oWbpDLGV3vUAHcABRWwH6rg_tViVGgpqPiFORa-nj37VFCC-tqVAlaE18
Message-ID: <CAAKAQ7LG8hws9tFJpyvxqhC06VOWvfMES+Vp+mDPV=uBkLWEfA@mail.gmail.com>
Subject: Re: [PATCH v2] ntb: ntb_tool: accept hexadecimal addresses in
 peer_mw_trans again
To: Koichiro Den <den@valinux.co.jp>
Cc: Jon Mason <jdmason@kudzu.us>, Dave Jiang <dave.jiang@intel.com>, 
	Allen Hubbe <allenbh@gmail.com>, ntb@lists.linux.dev, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev, yangqixiao <yangqixiao@inspur.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 30, 2026, Koichiro Den wrote:
> With v2, "0x1000:0x1000" now just clears the MW and returns success.
> Shouldn't that only happen when the whole size field really represents zero
> (e.g. "0x1000:0")?

Yes, the size is still parsed with %zu there, which stops at the 'x'.

> My first thought was to use kstrtou64(.., 0, ..) for both fields. But should
> "010" mean 8 or 10? Looking into it, it seems that "010:010" was (8, 8) before
> 21fbdc4d0b1e, is (10, 10) on mainline, and would be (8, 10) with v2.. :(
>
> I think the choice of base is the maintainer's call, but AFAIC it would be nice
> to document whichever rule we settle on.

Thanks, good catch. Unless Jon prefers otherwise, I'd use base 0 for both
fields in v3 (kstrtou64() for the address, kstrtoul() for the size): that
is what "%lli:%zi" did before 21fbdc4d0b1e, so "010:010" would be (8, 8)
again, and it matches every other number ntb_tool parses (kstrto*() with
base 0, or %lli). Trailing garbage would be rejected in both fields, so
"0x1000:0x1000" maps 0x1000 bytes and only a real zero unmaps, and I'd
document the rule next to the usage example at the top of ntb_tool.c.

I'll send v3 in a couple of days if there are no objections.

Best regards,
Oguzhan
